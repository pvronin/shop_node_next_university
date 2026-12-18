const express = require('express');
const router = express.Router();
const OpenAI = require("openai");

router.post('/', async (req, res) => {
    const { userMessage } = req.body;

    if (typeof userMessage !== 'string' || !userMessage.trim()) {
        return res.status(400).json({
            success: false,
            error: "پیام نمی‌تواند خالی باشد"
        });
    }

    // چت هوش مصنوعی تنها بخش پروژه است که به سرویس خارجی نیاز دارد.
    // نبودن کلید نباید مانع روشن شدن سایر بخش‌های فروشگاه شود.
    if (!process.env.OPENROUTER_API_KEY) {
        return res.status(503).json({
            success: false,
            error: "سرویس چت در این اجرا تنظیم نشده است. سایر بخش‌های فروشگاه مستقل از این سرویس کار می‌کنند."
        });
    }

    try {
        const openrouterClient = new OpenAI({
            apiKey: process.env.OPENROUTER_API_KEY,
            baseURL: "https://openrouter.ai/api/v1"
        });

        const completion = await openrouterClient.chat.completions.create({
            model: "nvidia/nemotron-3-ultra-550b-a55b:free",
            messages: [{ role: "user", content: userMessage.trim() }],
            max_tokens: 1000,
            temperature: 0.7
        });

        const assistantMessage =
            completion.choices[0]?.message?.content || "پاسخی دریافت نشد";

        return res.json({
            success: true,
            reply: assistantMessage
        });
    } catch (error) {
        console.error("OpenRouter API error:", error.message);
        return res.status(502).json({
            success: false,
            error: "ارتباط با سرویس چت برقرار نشد."
        });
    }
});

module.exports = router;
