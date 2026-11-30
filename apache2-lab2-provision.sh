
cp -vf /vagrant/files/apolo.olimpo.test/privado/ /var/www/apolo.olimpo.test/privado/
cp -vf /vagrant/files/apolo.olimpo.test/.htpasswd-apolo

chown root:www-data /etc/apache2/htpasswd-apolo

sudo chmod 640 /etc/apache2/.htpasswd-apolo
