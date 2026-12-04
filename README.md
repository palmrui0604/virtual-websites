# Laboratorio web 3: Acceso web seguro

Lo primero que debemos hacer es activar el firewall `ufw`, y configurarlo para permitir los puertos de `ssh`, `http` y `https`:
![1](screenshots/1.png)

El segundo paso es crear un certificado ssl para verificar la autenticidad del servidor web y permitir la conexión segura:
![2](screenshots/2.png)

Al haber introducido el comando anterior, se nos pedirá rellenar una serie de datos relacionados con la organización que crea el certificado:
![3](screenshots/3.png)

Ahora, para configurar la creación de la clave privada, vamos a crear el archivo `olimpo.cnf`:  
![4](screenshots/4.png)

Introduciendo el siguiente comando, crearemos la clave privada y el certificado:  
![5](screenshots/5.png)

Con el siguiente comando podemos comprobar que el SAN se escribió correctamente:  
![6](screenshots/6.png)

Ahora debemos restringir los permisos de los archivos de claves, y para ello utilizaremos los siguientes comandos:  
![7](screenshots/7.png)

![8](screenshots/8.png)

Para crear el sitio necesitaremos el archivo de configuración, que estará ubicado en `/etc/apache2/sites-available/apolo.olimpo.test.ssl.conf`, y contendrá lo siguiente:  
![9](screenshots/9.png)

Para habilitar el sitio, debemos activar el módulo y el archivo de configuración del sitio:  
![10](screenshots/10.png)

Y por último, debemos comprobar la sintaxis del archivo y reiniciar el servicio:
![11](screenshots/11.png)
