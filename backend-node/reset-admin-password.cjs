
require('dotenv').config();

const prisma = require('./prismadb');
const bcrypt = require('bcrypt');
const readline = require('readline/promises');
const { stdin, stdout } = require('process');

async function main() {
  const rl = readline.createInterface({ input: stdin, output: stdout });

  try {
    const password = await rl.question('رمز جدید مدیر را وارد کن: ');

    if (password.length < 8) {
      throw new Error('رمز باید حداقل ۸ کاراکتر باشد.');
    }

    const admin = await prisma.users.findUnique({
      where: { username: 'warshade' },
      select: { id: true, role: true }
    });

    if (!admin || admin.role !== 'admin') {
      throw new Error('حساب مدیر با این نام کاربری پیدا نشد.');
    }

    const passwordHash = await bcrypt.hash(password, 12);

    await prisma.users.update({
      where: { id: admin.id },
      data: { password_hash: passwordHash }
    });

    console.log('رمز حساب مدیر با موفقیت تغییر کرد.');
  } finally {
    rl.close();
    await prisma.$disconnect();
  }
}

main().catch(error => {
  console.error('خطا:', error.message);
  process.exitCode = 1;
});
