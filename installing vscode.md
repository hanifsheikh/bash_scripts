sudo tar -xzf code-stable-x64-1771531559.tar.gz -C /opt
sudo mv /opt/VSCode-linux-x64 /opt/vscode


sudo ln -sf /opt/vscode/bin/code /usr/local/bin/code


sudo nano /usr/share/applications/vscode.desktop

[Desktop Entry]
Version=1.0
Type=Application
Name=Visual Studio Code
GenericName=Code Editor
Comment=Code Editing. Redefined.
Exec=/opt/vscode/bin/code
Icon=/opt/vscode/resources/app/resources/linux/code.png
Terminal=false
Categories=Development;IDE;
Keywords=vscode;code;editor;
StartupWMClass=Code
MimeType=text/plain;



code
