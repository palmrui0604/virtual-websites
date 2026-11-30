# Laboratorio web 2: Seguridad

## Proteger un directorio con .htaccess

El primer paso consiste en preparar el directorio con:
```
sudo mkdir -p /var/www/apolo.olimpo.test/privado
```
![Primera captura](screenshots/1.png)

En el archivo de configuración del sitio debemos crear el siguiente bloque para configurar la autentificación:
![Segunda captura](screenshots/2.png)

Ahora debemos comprobar la configuración del sitio y recargar el servicio de apache:
![Tercera captura](screenshots/3.png)

Con los siguientes comandos se creará un archivo de contraseñas, con el usuario `alumno`, y se le configurarán los permisos:
![Cuarta captura](screenshots/4.png)

Ahora debemos crear el archivo `/var/www/apolo.olimpo.test/privado/.htaccess` con el siguiente contenido:
![Quinta captura](screenshots/5.png)

Una vez creado el archivo de acceso, vamos a crear un archivo `index.html` dentro del directorio `privado`:
![Sexta captura](screenshots/6.png)

### Comprobación

Si intentamos acceder sin autenticarnos, recibiremos el error `401 Unauthorized`:
![Séptima captura](screenshots/7.png)

Si nos autenticamos para acceder, podremos recibir el contenido del directorio `privado`:
![Octava captura](screenshots/8.png)

Para terminar, si nos intentamos autenticar pero introducimos una contraseña incorrecta recibiremos el error `401 Unauthorized`:
![Novena captura](screenshots/9.png)
