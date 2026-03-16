const express = require('express');
const app = express();
const PORT = process.env.PORT || 7860;  // Changed default port to 7860 for Hugging Face

app.get('/', (req, res) => {
    res.json({ message: 'Hello from Container!' });
});

app.listen(PORT, '0.0.0.0', () => {  // Fixed: '0.0.0.0' (was '0.0' missing the last .0)
    console.log(`Server running on port ${PORT}`);
});