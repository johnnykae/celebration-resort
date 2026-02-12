# 🚀 RCCG Celebration Portal - Render Deployment Guide

## Complete Production-Ready System Features

✅ **PostgreSQL Database** (Render managed)  
✅ **Free WhatsApp Automation** (CallMeBot API - no signup)  
✅ **Birthday Banner Generation** (Node Canvas)  
✅ **Cloudinary Image Storage** (free tier)  
✅ **Automatic Cron Jobs** (Render scheduled jobs)  
✅ **Dual WhatsApp Sending** (member + church group)  
✅ **Photo Request System** (day before birthday)  
✅ **SEO Optimized** (meta tags, schema, sitemap)  
✅ **Mobile Responsive** (Tailwind CSS)  
✅ **Zero Traditional Hosting** (works on free Render tier)

---

## 🎯 How The System Works

### Day Before Birthday (Automated)
**9:00 AM Lagos Time**
1. System finds members with birthday tomorrow
2. Sends WhatsApp: "Hi! Birthday tomorrow, send photo for banner!"
3. Member replies with photo via WhatsApp
4. Webhook saves photo to database

### Birthday Day (Automated)  
**8:00 AM Lagos Time**
1. System generates personalized banner (1080x1080px)
2. Uploads to Cloudinary
3. Sends **TWO** WhatsApp messages:
   - ✅ To **member** directly (with banner + greeting)
   - ✅ To **church WhatsApp group** (celebration alert)
4. Logs everything to database

---

## 📦 Step 1: Deploy to Render

### 1.1 Create Render Account
Go to [render.com](https://render.com) and sign up (free).

### 1.2 Create PostgreSQL Database
1. Click **"New +"** → **"PostgreSQL"**
2. Name: `rccg-celebration-db`
3. Database: `rccg_celebration`
4. User: `rccg_user`
5. Region: Choose closest to Nigeria (Frankfurt or Singapore)
6. Plan: **Free**
7. Click **"Create Database"**
8. **SAVE** the connection string (looks like `postgresql://user:pass@host/db`)

### 1.3 Run Database Migration
In Render PostgreSQL dashboard:
1. Click **"Connect"** → **"External Connection"**
2. Copy the PSQL command
3. Run on your local machine:
```bash
psql postgresql://user:pass@host/db < migrations/001_initial_schema.sql
```

Or use Render's web console to paste the SQL directly.

### 1.4 Create Web Service
1. Click **"New +"** → **"Web Service"**
2. Connect your GitHub repo (or deploy from code)
3. Settings:
   - **Name:** `rccg-celebration`
   - **Environment:** `Node`
   - **Build Command:** `npm install`
   - **Start Command:** `npm start`
   - **Plan:** Free
4. **Environment Variables** (click "Advanced"):
```
DATABASE_URL = [paste your PostgreSQL connection string]
NODE_ENV = production
APP_URL = https://rccg-celebration.onrender.com
CALLMEBOT_API_KEY = [get from CallMeBot setup below]
CHURCH_WHATSAPP_GROUP = +2348012345678
CLOUDINARY_CLOUD_NAME = [from Cloudinary]
CLOUDINARY_API_KEY = [from Cloudinary]
CLOUDINARY_API_SECRET = [from Cloudinary]
CRON_SECRET = [generate random 32-char string]
```
5. Click **"Create Web Service"**

---

## 📱 Step 2: Setup FREE WhatsApp (CallMeBot)

### Why CallMeBot?
- ✅ **100% FREE** forever
- ✅ **No API signup** or verification
- ✅ **No credit card** required
- ✅ Works with personal WhatsApp
- ✅ Unlimited messages

### Setup Instructions

**For YOUR Phone (to send messages):**
1. Add **+34 644 57 89 09** to your phone contacts
2. Send this exact message: `I allow callmebot to send me messages`
3. You'll receive your **API key** instantly
4. Save this key → add to Render environment variables

**For Church Group:**
1. Create a WhatsApp group for birthday notifications
2. Add the CallMeBot number to the group
3. Send: `I allow callmebot to send me messages`
4. Get group phone number (group creator's number)

### Test It
```bash
curl "https://api.callmebot.com/whatsapp.php?phone=+2348012345678&text=Test&apikey=YOUR_API_KEY"
```

---

## 🖼️ Step 3: Setup Cloudinary (Image Storage)

Banner images need public URLs. Cloudinary free tier gives 25GB.

1. Go to [cloudinary.com/users/register/free](https://cloudinary.com/users/register/free)
2. Sign up (free, no credit card)
3. Dashboard → **Account Details**:
   - Copy **Cloud Name**
   - Copy **API Key**
   - Copy **API Secret**
4. Add all three to Render environment variables

---

## ⏰ Step 4: Setup Render Cron Jobs

Render replaces traditional cron with HTTP-triggered scheduled jobs.

### 4.1 Create Photo Request Job
1. In Render dashboard → **"New +"** → **"Cron Job"**
2. Settings:
   - **Name:** `rccg-photo-request`
   - **Command:** `curl -X POST https://rccg-celebration.onrender.com/api/cron/photo-request -H "Authorization: Bearer YOUR_CRON_SECRET"`
   - **Schedule:** `0 9 * * *` (9 AM daily Lagos time - adjust for UTC offset)
3. Click **"Create Cron Job"**

### 4.2 Create Birthday Banner Job
1. **"New +"** → **"Cron Job"**
2. Settings:
   - **Name:** `rccg-send-banners`
   - **Command:** `curl -X POST https://rccg-celebration.onrender.com/api/cron/send-banners -H "Authorization: Bearer YOUR_CRON_SECRET"`
   - **Schedule:** `0 8 * * *` (8 AM daily)
3. Click **"Create Cron Job"**

**Important:** Replace `YOUR_CRON_SECRET` with the random string you generated.

---

## 🌍 Step 5: Configure Domain & SSL

Your Render URL: `https://rccg-celebration.onrender.com`

**Custom Domain (Optional):**
1. Buy domain (e.g., Namecheap, GoDaddy)
2. In Render → Settings → Custom Domain
3. Add your domain
4. Update DNS records as shown
5. SSL certificate auto-generated (free)

---

## 🔐 Step 6: Security Setup

### Webhook Secret
For CallMeBot webhook (if using pro version):
```bash
openssl rand -base64 32
```
Save this as `WEBHOOK_SECRET` in environment variables.

### Database Backup
Render auto-backs up PostgreSQL daily (free tier: 7 days retention).

---

## 🧪 Testing

### Test Database Connection
```bash
curl https://rccg-celebration.onrender.com/api/health
```
Should return: `{"status":"healthy"}`

### Test Member Creation
```bash
curl -X POST https://rccg-celebration.onrender.com/api/members \
  -H "Content-Type: application/json" \
  -d '{
    "firstname": "Grace",
    "lastname": "Adeyemi",
    "phone": "+2348012345678",
    "date_of_birth": "1990-12-25",
    "member_type": "old"
  }'
```

### Test WhatsApp
```bash
curl https://rccg-celebration.onrender.com/api/cron/photo-request \
  -H "Authorization: Bearer YOUR_CRON_SECRET" \
  -X POST
```

Check logs in Render dashboard.

---

## 📊 Monitoring

### Render Dashboard
- **Logs:** Real-time server logs
- **Metrics:** CPU, RAM usage
- **Events:** Deploys, restarts

### Database Queries
Access PostgreSQL console:
```sql
-- Check total members
SELECT COUNT(*) FROM members;

-- Today's birthdays
SELECT * FROM members 
WHERE TO_CHAR(date_of_birth, 'MM-DD') = TO_CHAR(CURRENT_DATE, 'MM-DD');

-- Recent logs
SELECT * FROM birthday_logs ORDER BY created_at DESC LIMIT 10;
```

---

## 💰 Cost Breakdown

| Service | Plan | Cost |
|---|---|---|
| Render Web Service | Free | $0 |
| PostgreSQL Database | Free | $0 |
| Render Cron Jobs (2x) | Free | $0 |
| CallMeBot WhatsApp | Free | $0 |
| Cloudinary Storage | Free 25GB | $0 |
| SSL Certificate | Auto | $0 |
| **TOTAL** | | **$0/month** |

### Upgrade Triggers (Optional)
- **Render Starter ($7/mo):** If free tier suspends after inactivity
- **Cloudinary Pro ($99/mo):** If >25GB storage or >25k transformations
- **Twilio WhatsApp:** If CallMeBot limits hit (~$0.005/message)

---

## 🚨 Troubleshooting

### "Database connection failed"
- Check `DATABASE_URL` in environment variables
- Verify database is running in Render dashboard
- Check firewall rules (Render auto-configures)

### "CallMeBot not sending"
- Verify API key is correct
- Check phone number format (+234...)
- Ensure number messaged CallMeBot to activate

### "Cron job not running"
- Check cron schedule (must be UTC time)
- Verify `CRON_SECRET` matches
- Check Render cron job logs

### "Banner generation failing"
- Verify Cloudinary credentials
- Check Canvas module installed (`npm list canvas`)
- Check memory limits (upgrade if needed)

---

## 📱 Managing The Portal

### Add Members
1. Go to your portal URL
2. Click "Add Member"
3. Fill form, submit
4. Or use "Bulk Import" for spreadsheets

### Update Settings
```sql
UPDATE settings 
SET setting_value = 'Your custom message {firstname}' 
WHERE setting_key = 'birthday_message';
```

### View Logs
```sql
SELECT m.firstname, m.lastname, bl.log_type, bl.status, bl.sent_at
FROM birthday_logs bl
JOIN members m ON m.id = bl.member_id
ORDER BY bl.sent_at DESC
LIMIT 20;
```

---

## 🎨 Customization

### Change Banner Colors
Edit `api/utils/banner-generator.js`:
```javascript
const bgColor1 = { r: 26, g: 10, b: 46 };   // Deep purple
const bgColor2 = { r: 123, g: 47, b: 190 }; // Accent purple
const goldColor = { r: 201, g: 168, b: 76 };
```

### Change Message Templates
Update in database `settings` table or via SQL:
```sql
UPDATE settings SET setting_value = 'New message' WHERE setting_key = 'birthday_message';
```

---

You're all set! The system will automatically celebrate every birthday from now on. 🎉
