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

## Restringir el acceso a una página por IP

El primer paso consiste en crear la página que vamos a restringir, para ello usaremos estos comandos:
```
sudo mkdir -p /var/www/apolo.olimpo.test/html/solo-ip
echo "Acceso permitido desde esta IP" | sudo tee /var/www/apolo/apolo.olimpo.test/solo-ip/index.html
```
![Décima captura](screenshots/10.png)

Ahora, deberemos realizar la configuración en el archivo `apolo.olimpo.test.conf`, con una directiva `<Directory>` para que sólo afecte al directorio `solo-ip` y usando la directiva `RequireAll` para limitar el acceso por IP:
![Undécima captura](screenshots/11.png)

Una vez hecho esto, comprobamos la sintaxis del archivo y reiniciamos el servicio Apache:
![Duodécima captura](screenshots/12.png)

### Comprobación

Desde el host, utilizaremos el siguiente comando, que deberá devolver `403 Forbidden`:
```
curl -i -H 'Host: apolo.olimpo.test' http://192.168.57.11/html/solo-ip/
```
![Decimotercera captura](screenshots/13.png)

Y desde el Servidor DNS, deberemos recibir `200 OK` al introducir el siguiente comando:
```
curl -i http://apolo.olimpo.test/html/solo-ip/
```
![Decimocuarta captura](screenshots/14.png)


## Restringir el acceso a una página por dominio

El primer paso es crear la página de prueba con los siguientes comandos:
```
sudo mkdir -p /var/www/apolo.olimpo.test/html/solo-dominio
echo "Acceso permitido" | sudo tee /var/www/apolo.olimpo.test/html/solo-dominio/index.html
```
![Decimoquinta captura](screenshots/15.png)

Antes de restringir el acceso por dominio, deberemos comprobar que funciona la resolución directa e inversa:
![Decimosexta captura](screenshots/16.png)

Ahora, vamos a modificar el archivo `apolo.olimpo.test.conf` para que bloquee el nombre `ns1.olimpo.test`
![Decimoséptima captura](screenshots/17.png)

Por último, vamos a comprobar la sintaxis del archivo y reiniciar el servicio:
![Decimoctava captura](screenshots/18.png)

### Comprobación:

Desde el servidor `ns1.olimpo.test`, si intentamos acceder, recibimos el error `403 Forbidden`
![Decimonovena captura](screenshots/19.png)

Si accedemos desde el host, podemos acceder perfectamente a la página:
![Vigésima captura](screenshots/20.png)

