# Laboratorio web 3: Acceso web seguro

Lo primero que debemos hacer es activar el firewall `ufw`, y configurarlo para permitir los puertos de `ssh`, `http` y `https`:
![1](screenshots/1.png)

El segundo paso es crear un certificado ssl para verificar la autenticidad del servidor web y permitir la conexión segura:
![2](screenshots/2.png)

Al haber introducido el comando anterior, se nos pedirá rellenar una serie de datos relacionados con la organización que crea el certificado:
![3](screenshots/3.png)
