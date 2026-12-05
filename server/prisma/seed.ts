import bcrypt from 'bcryptjs';
import prisma from '../src/database/prisma';

async function main() {
  const passwordHash = await bcrypt.hash('Test@12345', 12);

  const user = await prisma.user.create({
    data: {
      email: 'test@showfolio.com',
      passwordHash,
      name: 'Test User',
      role: 'USER',
    },
  });

  console.log('Test user created:', user.email);
}

main()
  .catch((error) => {
    console.error(error);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
