# 📤 Saving Your Retail DSS Project to GitHub

## Quick Overview

This guide will help you:
1. ✅ Save your project to GitHub
2. ✅ Download it to your local computer
3. ✅ Set up for local development

---

## Method 1: Save to GitHub (Recommended)

### Prerequisites:
- GitHub account
- Emergent paid subscription
- Write access to your GitHub repository

### Steps:

#### 1. Connect GitHub Account

**First Time Setup:**
1. Click your **profile icon** at the top of Emergent interface
2. Click **"Connect GitHub"** button
3. You'll be redirected to GitHub authorization page
4. Click **"Authorize Emergent"** to grant permissions
5. You'll be redirected back to Emergent

#### 2. Save Your Project

**In the Chat Interface:**
1. Look for the **"Save to GitHub"** button (usually near chat input)
2. Click it to open the save dialog
3. **Select or Create Repository:**
   - Choose existing repository, OR
   - Create new repository
4. **Select Branch:**
   - Use `main` for production code
   - Create new branch for features (e.g., `feature/retail-dss`)
5. Click **"PUSH TO GITHUB"**
6. Wait for confirmation message

**Note**: Emergent handles commit messages automatically - no need to write them!

#### 3. Verify on GitHub

1. Go to `https://github.com/yourusername/your-repo-name`
2. Check that all files are present:
   - ✅ `/backend/` directory
   - ✅ `/frontend/` directory
   - ✅ `README.md`
   - ✅ All source files

---

## Method 2: Download to Local Computer

### Option A: Clone from GitHub (After Save)

**Prerequisites:**
- Git installed on your computer
- Project already saved to GitHub

**Steps:**

1. **Open Terminal/Command Prompt**

2. **Navigate to desired directory:**
   ```bash
   cd ~/Projects
   ```

3. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/retail-dss.git
   cd retail-dss
   ```

4. **Install dependencies:**
   ```bash
   # Backend
   cd backend
   yarn install
   
   # Frontend (optional, minimal deps)
   cd ../frontend
   yarn install
   ```

5. **Configure environment:**
   ```bash
   # Copy and edit .env file
   cd backend
   cp .env.example .env
   nano .env  # or use your preferred editor
   ```

6. **Set up MySQL database:**
   ```bash
   # Create database
   mysql -u root -p
   CREATE DATABASE retail_dss;
   
   # Import schema
   mysql -u root -p retail_dss < ../sql/retail_dss.sql
   ```

7. **Start the application:**
   ```bash
   cd backend
   yarn start
   ```

8. **Access the app:**
   - Open browser: `http://localhost:3000`

### Option B: Manual File Copy (VS Code View)

**For Small Projects or Specific Files:**

1. **Open VS Code View in Emergent:**
   - Click the VS Code icon in Emergent interface

2. **Navigate to files:**
   - Use file explorer on left side
   - Browse to `/app/backend/` and `/app/frontend/`

3. **Copy file contents:**
   - Open each file
   - Select all (Ctrl+A / Cmd+A)
   - Copy (Ctrl+C / Cmd+C)
   - Paste into your local text editor

**Limitations:**
- Time-consuming for large projects
- Easy to miss files
- Manual recreation of directory structure

---

## Project Structure on GitHub

```
retail-dss/
├── README.md                 # Project documentation
├── DEPLOYMENT_STRUCTURE.md   # Deployment guide
├── DEPLOYMENT_FIX.md        # Build error fixes
├── backend/                  # Node.js backend
│   ├── server.js
│   ├── package.json
│   ├── yarn.lock
│   ├── .env.example         # Template for environment variables
│   ├── routes/              # API routes
│   │   ├── stores.js
│   │   ├── dashboard.js
│   │   ├── employees.js
│   │   ├── whatif.js
│   │   └── kpi.js
│   └── src/                 # Services
│       ├── db.js
│       └── predictor.js
├── frontend/                 # Static frontend
│   ├── package.json
│   ├── yarn.lock
│   └── public/              # HTML, CSS, JS
│       ├── index.html
│       ├── dashboard.html
│       ├── map.html
│       ├── workforce.html
│       ├── whatif.html
│       ├── css/
│       └── js/
└── sql/                      # Database schema
    └── retail_dss.sql
```

---

## Troubleshooting

### Issue: "GitHub Connection Failed"

**Solution:**
1. Go to GitHub.com → Settings → Applications
2. Find "Emergent" in Installed GitHub Apps
3. Click "Uninstall"
4. Return to Emergent and reconnect

### Issue: "Push Conflicts"

**Solution:**
- Create a new branch to avoid conflicts:
  - Instead of pushing to `main`
  - Create branch: `feature/retail-dss-v1`
  - Push to new branch
  - Merge later via GitHub Pull Request

### Issue: "Repository Not Found"

**Solution:**
- Check repository name spelling
- Verify you have access permissions
- Ensure repository is not private (or you have access)

### Issue: "Cannot Clone Repository Locally"

**Solution:**
1. Verify Git is installed: `git --version`
2. Check SSH keys are set up (if using SSH)
3. Use HTTPS instead: `git clone https://...`
4. Check GitHub credentials

---

## Local Development Setup

### Requirements:
- Node.js 18+ (`node --version`)
- Yarn (`yarn --version`)
- MySQL 5.7+ or MariaDB 10+

### Environment Variables:

Create `/backend/.env` with:
```env
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=your_mysql_user
DB_PASSWORD=your_mysql_password
DB_NAME=retail_dss
PORT=3000
NODE_ENV=development
```

### Database Setup:

```bash
# 1. Create database
mysql -u root -p
CREATE DATABASE retail_dss;
EXIT;

# 2. Import schema
mysql -u root -p retail_dss < sql/retail_dss.sql

# 3. Create user (optional)
mysql -u root -p
CREATE USER 'retail_user'@'localhost' IDENTIFIED BY 'your_password';
GRANT ALL PRIVILEGES ON retail_dss.* TO 'retail_user'@'localhost';
FLUSH PRIVILEGES;
```

### Start Development Server:

```bash
cd backend
yarn start

# Or with auto-reload:
yarn dev
```

**Access**: http://localhost:3000

---

## Best Practices

### 1. Save Frequently
- Push to GitHub after completing each feature
- Don't wait until the end of session
- Emergent has context limits - save before hitting them

### 2. Use Branches
- `main` - Production-ready code
- `develop` - Development branch
- `feature/feature-name` - New features
- `fix/bug-name` - Bug fixes

### 3. Test Before Saving
- Use Preview button in Emergent
- Test all pages and APIs
- Verify nothing is broken

### 4. Document Changes
- Update README.md with new features
- Keep documentation in sync with code
- Add comments for complex logic

### 5. Protect Sensitive Data
- Never commit `.env` file with actual passwords
- Use `.env.example` with placeholder values
- Keep database credentials secret

---

## Quick Commands Reference

### Git Commands:
```bash
# Clone repository
git clone https://github.com/username/repo.git

# Check status
git status

# Pull latest changes
git pull origin main

# Create new branch
git checkout -b feature/new-feature

# View branches
git branch

# Switch branches
git checkout main
```

### Yarn Commands:
```bash
# Install dependencies
yarn install

# Start server
yarn start

# Development with auto-reload
yarn dev

# Add new package
yarn add package-name
```

---

## Support

If you encounter issues:
1. Check Emergent documentation
2. Review this guide's troubleshooting section
3. Contact Emergent support
4. Check GitHub integration status

---

**Your Retail DSS project is ready to be saved to GitHub and deployed!** 🚀
