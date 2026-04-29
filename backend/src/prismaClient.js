require('dotenv').config();
const { PrismaClient } = require('@prisma/client');

// PrismaClient instance
const prisma = new PrismaClient();

module.exports = prisma;
