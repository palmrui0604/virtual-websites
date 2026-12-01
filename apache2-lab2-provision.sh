
cp -vf /vagrant/files/apolo.olimpo.test/privado/index.html  /var/www/apolo.olimpo.test/privado/index.html
cp -vf /vagrant/files/apolo.olimpo.test/privado/.htaccess /var/www/apolo.olimpo.test/privado/.htaccess
cp -vf /vagrant/files/apolo.olimpo.test/.htpasswd-apolo /etc/apache2/.htpasswd-apolo

chown root:www-data /etc/apache2/.htpasswd-apolo

sudo chmod 640 /etc/apache2/.htpasswd-apolo
