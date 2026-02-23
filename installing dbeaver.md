# Extract to /opt with sudo
sudo tar -xzf dbeaver-ce-25.3.5-linux-x86_64.tar.gz -C /opt


# Create a symlink in /usr/local/bin
sudo ln -sf /opt/dbeaver/dbeaver /usr/local/bin/dbeaver


# Create desktop entry
sudo nano /usr/share/applications/dbeaver.desktop



[Desktop Entry]
Version=1.0
Type=Application
Name=DBeaver Community
GenericName=Universal Database Tool
Comment=Universal Database Manager and SQL Client
Exec=/opt/dbeaver/dbeaver
Icon=/opt/dbeaver/icon.xpm
Terminal=false
Categories=Development;Database;IDE;
Keywords=sql;database;jdbc;
StartupWMClass=DBeaver
MimeType=application/sql;
