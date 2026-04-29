const express = require('express');
const cors = require('cors');
const path = require('path');
const http = require('http');
const { Server } = require('socket.io');
const prisma = require('./prismaClient');

const app = express();
const server = http.createServer(app);

// Initialize Socket.io
const io = new Server(server, {
  cors: {
    origin: '*',
  }
});

app.use(cors());
app.use(express.json());
app.use('/uploads', express.static(path.join(__dirname, '../uploads')));

// Routes
app.use('/api/auth', require('./routes/auth'));
app.use('/api/products', require('./routes/products'));
app.use('/api/chats', require('./routes/chats'));

// Socket.io for Real-time chat
io.on('connection', (socket) => {
  console.log('A user connected:', socket.id);

  // User joins their own room (based on their user ID) to receive messages
  socket.on('join', (userId) => {
    socket.join(`user_${userId}`);
    console.log(`User ${userId} joined room user_${userId}`);
  });

  // Handle sending a message
  socket.on('send_message', async (data) => {
    const { chatId, senderId, receiverId, text } = data;
    
    // Save message to DB
    const message = await prisma.message.create({
      data: {
        chatId: parseInt(chatId),
        senderId: parseInt(senderId),
        text: text
      },
      include: {
        sender: {
          select: { id: true, name: true }
        }
      }
    });

    // Broadcast to the receiver's room
    io.to(`user_${receiverId}`).emit('receive_message', message);
    // Also send back to sender so they know it was sent successfully (optional)
    io.to(`user_${senderId}`).emit('receive_message', message);
  });

  socket.on('disconnect', () => {
    console.log('User disconnected:', socket.id);
  });
});

const PORT = process.env.PORT || 3000;
server.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
