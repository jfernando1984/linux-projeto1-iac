#!/bin/bash

echo "Estou criando os diretórios..."

mkdir /adm
mkdir /publico
mkdir /sec
mkdir /ven

echo "Estou criando os grupos de usuários..."

groupadd GRP_ADM
groupadd GRP_SEC
groupadd GRP_VEN

echo "Estou criando os usuários, e os adicionando nos grupos..."

useradd carlos -ms /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_ADM
useradd joao -ms /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_ADM
useradd maria -ms /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_ADM

useradd debora -ms /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_VEN
useradd roberto -ms /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_VEN
useradd sebastiana -ms /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_VEN

useradd amanda -ms /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_SEC
useradd josefina -ms /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_SEC
useradd rogerio -ms /bin/bash -p $(openssl passwd -6 Senha123) -G GRP_SEC

echo "Estou especificando as permissões dos diretórios..."

chown root:GRP_ADM /adm
chown root:GRP_SEC /sec
chown root:GRP_VEN /ven

chmod 770 /adm
chmod 777 /publico
chmod 770 /sec
chmod 770 /ven


echo "Processo de criação de pastas, grupos, usuários e permissões finalizados com sucesso!"
