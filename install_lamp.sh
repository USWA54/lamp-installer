#!/bin/bash

# Bash Script to Install LAMP Stack (XAMPP Alternative)

# Step 1: Update package list
echo "Updating package lists..."
sudo apt update -y

# Step 2: Install Apache web server
echo "Installing Apache..."
sudo apt install apache2 -y

# Step 3: Enable Apache to start at boot and start the service now
echo "Enabling and starting Apache service..."
sudo systemctl enable apache2
sudo systemctl start apache2

# Step 4: Install MySQL server (database)
echo "Installing MySQL..."
sudo apt install mysql-server -y

# Step 5: Secure MySQL installation (set root password, remove test DB, etc.)
echo "Securing MySQL installation..."
sudo mysql_secure_installation

# Step 6: Install PHP and PHP-MySQL integration
echo "Installing PHP..."
sudo apt install php libapache2-mod-php php-mysql -y

# Step 7: Restart Apache to apply PHP module changes
echo "Restarting Apache to apply PHP..."
sudo systemctl restart apache2

# Step 8: Create a test PHP file to verify PHP is wor2deking
echo "Creating PHP test file..."
echo "<?php phpinfo(); ?>" | sudo tee /var/www/html/info.php

# Step 9: Done message with test link
echo "LAMP Stack installation completed!"
echo "You can test PHP at: http://localhost/info.php"
