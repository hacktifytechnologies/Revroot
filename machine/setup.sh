#!/bin/bash
set -e

echo "[*] Updating system..."
# [PRE-INSTALLED] package index update
# apt update -y >/dev/null

echo "[*] Installing dependencies..."
# [PRE-INSTALLED] apache2 php gcc libcap2-bin openssh-server
# apt install -y apache2 php gcc libcap2-bin openssh-server >/dev/null

echo "[*] Creating web directory..."
mkdir -p /var/www/html

echo "[*] Fixing permissions..."
chown -R www-data:www-data /var/www/html

echo "[*] Deploying SecureCorp Internal Portal..."
cat << 'PHPEOF' > /var/www/html/index.php
<?php session_start(); ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SecureCorp Internal Portal</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif; background: #f0f2f5; color: #1a1a2e; }
        header { background: linear-gradient(135deg, #1a365d, #2d5a87); color: white; padding: 1.5rem 2rem; }
        header h1 { font-size: 1.5rem; }
        nav { background: white; padding: 0.75rem 2rem; border-bottom: 1px solid #e2e8f0; display: flex; gap: 1.5rem; }
        nav a { color: #4a5568; text-decoration: none; }
        main { padding: 2rem; max-width: 1200px; margin: 0 auto; }
        .welcome { background: white; padding: 1.5rem; border-radius: 8px; margin-bottom: 1.5rem; }
        .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; }
        .stat-card { background: #edf2f7; padding: 1rem; border-radius: 6px; text-align: center; }
        .notice { background: #fff3cd; border-left: 4px solid #ffc107; padding: 1rem; margin: 1rem 0; }
        .notice code { background: #f8f9fa; padding: 0.2rem 0.4rem; border-radius: 3px; font-family: monospace; }
        footer { text-align: center; padding: 1.5rem; color: #64748b; font-size: 0.85rem; margin-top: 2rem; }
    </style>
</head>
<body>
    <header><h1>🔐 SecureCorp Internal Portal</h1><div style="opacity:0.9">Defence Contractor Operations Platform</div></header>
    <nav><a href="#">Dashboard</a><a href="#">Systems</a><a href="#">Logs</a><a href="#">Utilities</a><a href="#">Support</a></nav>
    <main>
        <div class="welcome"><h2>Welcome, Operator</h2><p>Internal access portal for infrastructure monitoring and maintenance tasks.</p></div>
        <div class="stats">
            <div class="stat-card"><div style="font-size:1.5rem;font-weight:700;color:#1a365d">24</div><div style="font-size:0.85rem;color:#4a5568">Active Nodes</div></div>
            <div class="stat-card"><div style="font-size:1.5rem;font-weight:700;color:#1a365d">99.7%</div><div style="font-size:0.85rem;color:#4a5568">Uptime</div></div>
            <div class="stat-card"><div style="font-size:1.5rem;font-weight:700;color:#1a365d">3</div><div style="font-size:0.85rem;color:#4a5568">Pending Tasks</div></div>
            <div class="stat-card"><div style="font-size:1.5rem;font-weight:700;color:#1a365d">v2.4.1</div><div style="font-size:0.85rem;color:#4a5568">Platform</div></div>
        </div>
        <div class="notice">
            <strong>ℹ️ System Notice:</strong> Debug utilities may exist on system for troubleshooting. 
            Access restricted to authorized personnel only. 
            <code>Check /usr/local/bin/ for diagnostic tools</code><br>
            <small style="color:#666;display:block;margin-top:0.5rem">
                ℹ️ Legacy config fragments available at <code>/assets/</code> for audit verification
            </small>
        </div>
    </main>
    <footer><small>© 2025 SecureCorp Technologies | Internal Use Only | Audit ID: SC-OP-2025-0414</small></footer>
</body>
</html>
PHPEOF

echo "[*] Deploying web-accessible credential fragments..."
mkdir -p /var/www/html/assets
echo '6f706572' > /var/www/html/assets/config.a      # oper
echo '61746f72' > /var/www/html/assets/config.b      # ator
echo '6f7040313233' > /var/www/html/assets/config.c  # op@123
chown -R www-data:www-data /var/www/html/assets
chmod 644 /var/www/html/assets/*

echo "[*] Starting services..."
systemctl enable apache2 ssh >/dev/null
systemctl restart apache2 ssh

echo "[*] Enabling SSH password auth..."
sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
systemctl restart ssh

echo "[+] Setup complete!"
echo "→ Web: http://<IP>/"
echo "→ SSH: ssh operator@<IP> (creds in /assets/)" 
