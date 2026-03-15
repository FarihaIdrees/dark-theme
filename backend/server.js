const express = require('express');
const fs = require('fs');
const cors = require('cors');
const app = express();

app.use(cors());
app.use(express.json());

const DATA_FILE = './data.json';

// 1. Theme read karne ke liye API
app.get('/get-theme', (req, res) => {
    const data = JSON.parse(fs.readFileSync(DATA_FILE));
    res.json(data);
});

// 2. Theme save karne ke liye API
app.post('/save-theme', (req, res) => {
    const newTheme = { isDarkMode: req.body.isDarkMode };
    fs.writeFileSync(DATA_FILE, JSON.stringify(newTheme));
    res.json({ message: "Theme saved successfully!" });
});

app.listen(3000, () => console.log("Server running on port 3000"));