#!/bin/bash

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

addgroup GRP_ADM --force-badname
addgroup GRP_VEN --force-badname
addgroup GRP_SEC --force-badname

chmod 777 /publico

chown root:GRP_ADM /adm
chmod 770 /adm

chown root:GRP_VEN /ven
chmod 770 /ven

chown root:GRP_SEC /sec
chmod 770 /sec

useradd carlos -m -s /bin/bash -p $(openssl passwd -crypt 123)
useradd maria -m -s /bin/bash -p $(openssl passwd -crypt 123)
useradd joao -m -s /bin/bash -p $(openssl passwd -crypt 123)

usermod carlos -G GRP_ADM
usermod maria -G GRP_ADM
usermod joao -G GRP_ADM

useradd debora -m -s /bin/bash -p $(openssl passwd -crypt 123)
useradd sebastiana -m -s /bin/bash -p $(openssl passwd -crypt 123)
useradd roberto -m -s /bin/bash -p $(openssl passwd -crypt 123)

usermod debora -G GRP_VEN
usermod sebastiana -G GRP_VEN
usermod roberto -G GRP_VEN

useradd josefina -m -s /bin/bash -p $(openssl passwd -crypt 123)
useradd amanda -m -s /bin/bash -p $(openssl passwd -crypt 123)
useradd rogerio -m -s /bin/bash -p $(openssl passwd -crypt 123)

usermod josefina -G GRP_SEC
usermod amanda -G GRP_SEC
usermod rogerio -G GRP_SEC
