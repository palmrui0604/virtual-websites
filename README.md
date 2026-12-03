# Laboratorio web 4: Pruebas de monitorización

El primer paso consiste en activar el módulo `status` de Apache con:
```
sudo a2enmod status
```
![1](screenshots/1.png)

A continuación, debemos modificar el archivo de configuración de la página, introduciendo el siguiente bloque:
![2](screenshots/2.png)

Comprobamos que la sintaxis es correcta y reiniciamos el servicio:  
![3](screenshots/3.png)

Y por último, podemos acceder a la página de estado con el siguiente comando:
```
curl http://apolo.olimpo.test/server-status?auto
```
![4](screenshots/4.png)

