const express = require('express');
const authMiddleware = require('../middleware/auth');
const prisma = require('../prismaClient');

const router = express.Router();

// Get all chats for the logged in user
router.get('/', authMiddleware, async (req, res) => {
  try {
    const userId = req.user.userId;
    
    const chats = await prisma.chat.findMany({
      where: {
        OR: [
          { buyerId: userId },
          { sellerId: userId }
        ]
      },
      include: {
        buyer: { select: { id: true, name: true } },
        seller: { select: { id: true, name: true } },
        product: { select: { id: true, title: true, imageUrl: true } },
        messages: {
          orderBy: { createdAt: 'desc' },
          take: 1
        }
      },
      orderBy: { createdAt: 'desc' }
    });
    
    res.json(chats);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Create or get chat for a product
router.post('/start', authMiddleware, async (req, res) => {
  try {
    const { productId, sellerId } = req.body;
    const buyerId = req.user.userId;

    if (buyerId === sellerId) {
      return res.status(400).json({ error: 'Cannot chat with yourself' });
    }

    // Check if chat already exists
    let chat = await prisma.chat.findFirst({
      where: {
        buyerId,
        sellerId,
        productId: parseInt(productId)
      }
    });

    if (!chat) {
      chat = await prisma.chat.create({
        data: {
          buyerId,
          sellerId,
          productId: parseInt(productId)
        }
      });
    }

    res.json(chat);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Get messages for a specific chat
router.get('/:chatId/messages', authMiddleware, async (req, res) => {
  try {
    const chatId = parseInt(req.params.chatId);
    
    // Check if user is part of the chat
    const chat = await prisma.chat.findUnique({ where: { id: chatId } });
    if (!chat) return res.status(404).json({ error: 'Chat not found' });
    if (chat.buyerId !== req.user.userId && chat.sellerId !== req.user.userId) {
      return res.status(403).json({ error: 'Access denied' });
    }

    const messages = await prisma.message.findMany({
      where: { chatId },
      include: {
        sender: { select: { id: true, name: true } }
      },
      orderBy: { createdAt: 'asc' }
    });

    res.json(messages);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Server error' });
  }
});

module.exports = router;
