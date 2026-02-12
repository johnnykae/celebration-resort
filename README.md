# 🎂 RCCG Celebration Portal - Complete Package

## What You're Getting

This is a **production-ready, zero-cost birthday automation system** for RCCG churches.

### ✅ Complete Feature Set

1. **Free WhatsApp Automation** (CallMeBot - no signup needed)
2. **PostgreSQL Database** (Render managed, free tier)
3. **Birthday Banner Generation** (Node.js Canvas, 1080x1080px)
4. **Dual WhatsApp Delivery**:
   - Member gets personal greeting + banner
   - Church group gets celebration notification
5. **Photo Request System** (day before birthday)
6. **Cloudinary Storage** (free 25GB)
7. **SEO Optimized** (meta tags, Open Graph, Schema.org)
8. **Mobile Responsive** (Tailwind CSS)
9. **Automatic Cron Jobs** (Render scheduled jobs)
10. **Bulk Import** (AI-powered CSV/image scanning)

### 💰 Total Cost: $0/month

Everything runs on free tiers:
- Render Web Service (Free)
- PostgreSQL Database (Free)  
- CallMeBot WhatsApp (Free, unlimited)
- Cloudinary (Free 25GB)
- SSL Certificate (Auto, free)

---

## 📁 Project Structure

```
rccg-celebration/
├── public/                      # Frontend (HTML/CSS/JS)
│   ├── index.html              # Main portal (SEO optimized)
│   ├── bulk-import.html        # AI bulk import page
│   └── assets/
│       └── logo.png            # RCCG logo (add yours)
│
├── api/                         # Backend (Node.js + Express)
│   ├── server.js               # Main server
│   ├── routes/                 # API endpoints
│   │   ├── members.js          # CRUD for members
│   │   ├── birthdays.js        # Birthday queries
│   │   ├── banner.js           # Banner generation
│   │   ├── settings.js         # Portal settings
│   │   ├── cron.js             # Cron job triggers
│   │   └── webhook.js          # WhatsApp photo receiving
│   ├── jobs/                   # Scheduled tasks
│   │   ├── photo-request.js    # Day-before photo request
│   │   └── send-banners.js     # Birthday banner sender
│   └── utils/                  # Helpers
│       ├── whatsapp.js         # CallMeBot integration
│       ├── banner-generator.js # Canvas banner creation
│       └── cloudinary.js       # Image uploads
│
├── migrations/                  # Database schemas
│   └── 001_initial_schema.sql  # PostgreSQL tables
│
├── config/
│   └── database.js             # DB connection
│
├── .env.example                # Environment template
├── package.json                # Dependencies
├── README.md                   # This file
└── DEPLOYMENT_GUIDE.md         # Step-by-step setup
```

---

## 🚀 Quick Start (5 Steps)

### 1. Deploy to Render
- Create PostgreSQL database
- Create Web Service
- Set environment variables

### 2. Setup CallMeBot (2 minutes)
- Message +34 644 57 89 09
- Get free API key instantly

### 3. Setup Cloudinary (2 minutes)
- Sign up (free, no CC)
- Copy credentials

### 4. Create Cron Jobs
- Photo request (9 AM daily)
- Banner sender (8 AM daily)

### 5. Test!
- Add a member with tomorrow's birthday
- Watch the magic happen

**Full guide:** See `DEPLOYMENT_GUIDE.md`

---

## 📸 How It Works

### Automated Flow

```
Day Before Birthday (9 AM)
  ↓
System finds members with birthday tomorrow
  ↓
Sends WhatsApp: "Send photo for banner!"
  ↓
Member replies with selfie
  ↓
Webhook saves to database


Birthday Day (8 AM)
  ↓
System generates 1080x1080 banner
  ↓
Uploads to Cloudinary
  ↓
Sends TWO WhatsApp messages:
  → Member (with banner)
  → Church group (celebration alert)
  ↓
Logs everything to database
```

---

## 🛠️ Tech Stack

**Frontend:**
- Vanilla HTML/CSS/JS
- Tailwind CSS (CDN)
- Font Awesome icons

**Backend:**
- Node.js 18+
- Express.js
- PostgreSQL (via node-pg)
- Node Canvas (banner generation)

**Services:**
- Render.com (hosting)
- CallMeBot (WhatsApp)
- Cloudinary (images)

---

## 📞 Support

**Issues?** Check `DEPLOYMENT_GUIDE.md` troubleshooting section.

**Questions?** All documented in the deployment guide.

**Customization?** Edit banner colors, messages, templates in code.

---

## 🎨 Customization Examples

### Change Banner Colors
Edit `api/utils/banner-generator.js`:
```javascript
const bgColor1 = { r: 26, g: 10, b: 46 };  // Your color here
```

### Change Messages
SQL query:
```sql
UPDATE settings SET setting_value = 'Your message {firstname}'
WHERE setting_key = 'birthday_message';
```

### Add Church Logo
1. Save logo as `public/assets/logo.png`
2. System auto-displays it

---

## ✅ Production Checklist

Before going live:
- [ ] PostgreSQL database created
- [ ] All environment variables set
- [ ] CallMeBot API key working
- [ ] Cloudinary credentials added
- [ ] Cron jobs created
- [ ] Test member added
- [ ] WhatsApp test successful
- [ ] Church group number configured
- [ ] Logo uploaded

---

## 📊 Expected Performance

**Free Tier Limits:**
- Members: Unlimited
- Photos: 25GB storage (≈10,000 photos)
- WhatsApp: Unlimited (CallMeBot)
- Database: 1GB (≈500,000 members)

**Upgrade only if:**
- Need >25GB photo storage
- Want faster banner generation
- Need 99.9% uptime SLA

---

Built with ❤️ for RCCG churches worldwide.
