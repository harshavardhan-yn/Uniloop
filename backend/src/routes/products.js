const express = require('express');
const { PrismaClient } = require('@prisma/client');
const multer = require('multer');
const path = require('path');
const authMiddleware = require('../middleware/auth');
const prisma = require('../prismaClient');

const router = express.Router();

// Multer setup for image uploads
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, path.join(__dirname, '../../uploads'));
  },
  filename: (req, file, cb) => {
    cb(null, `${Date.now()}_${file.originalname}`);
  }
});
const upload = multer({ storage });

// Get all products
router.get('/', async (req, res) => {
  try {
    const { category } = req.query;
    const filter = category ? { category } : {};
    
    const products = await prisma.product.findMany({
      where: filter,
      include: { seller: { select: { name: true } } },
      orderBy: { createdAt: 'desc' }
    });
    
    res.json(products);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Get single product
router.get('/:id', async (req, res) => {
  try {
    const product = await prisma.product.findUnique({
      where: { id: parseInt(req.params.id) },
      include: { seller: { select: { name: true, location: true } } }
    });
    if (!product) return res.status(404).json({ error: 'Product not found' });
    res.json(product);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Create product (Protected)
router.post('/', authMiddleware, upload.single('image'), async (req, res) => {
  try {
    const { title, price, location, description, category } = req.body;
    const sellerId = req.user.userId;
    
    let imageUrl = null;
    if (req.file) {
      // Assuming server runs on localhost:3000
      imageUrl = `http://localhost:3000/uploads/${req.file.filename}`;
    } else if (req.body.imageUrl) {
      // Fallback if URL is passed instead of file
      imageUrl = req.body.imageUrl;
    }

    const product = await prisma.product.create({
      data: {
        title,
        price,
        location,
        description,
        category,
        imageUrl,
        sellerId
      }
    });

    res.status(201).json(product);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Server error' });
  }
});

module.exports = router;
