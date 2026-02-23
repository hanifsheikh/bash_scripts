# Go to your PHP source directory
cd ~/Downloads/php-8.4.18

# List the php.ini templates
ls -la php.ini-*


# Create the etc directory if it doesn't exist
sudo mkdir -p /usr/local/php84/etc

# Copy the development version (for local development)
sudo cp php.ini-development /usr/local/php84/etc/php.ini

# OR copy production version (if you prefer)
sudo cp php.ini-production /usr/local/php84/etc/php.ini


# Set timezone
sudo sed -i 's/;date.timezone =/date.timezone = Asia\/Kolkata/' /usr/local/php84/etc/php.ini

# Set memory limit
sudo sed -i 's/memory_limit = 128M/memory_limit = 256M/' /usr/local/php84/etc/php.ini

# Enable error display
sudo sed -i 's/display_errors = Off/display_errors = On/' /usr/local/php84/etc/php.ini
sudo sed -i 's/display_startup_errors = Off/display_startup_errors = On/' /usr/local/php84/etc/php.ini

# Increase upload limits
sudo sed -i 's/post_max_size = 8M/post_max_size = 64M/' /usr/local/php84/etc/php.ini
sudo sed -i 's/upload_max_filesize = 2M/upload_max_filesize = 64M/' /usr/local/php84/etc/php.ini





# Check which php.ini PHP is using
php --ini

# You should see:
# Configuration File (php.ini) Path: /usr/local/php84/etc
# Loaded Configuration File:         /usr/local/php84/etc/php.ini

# Check a specific setting
php -i | grep memory_limit
php -i | grep date.timezone
