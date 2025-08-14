#!/bin/bash

# Limpar regras anteriores
iptables -F

# Definir política padrão (ACCEPT) para as cadeias INPUT, OUTPUT e FORW>iptables -P INPUT ACCEPT
iptables -P OUTPUT ACCEPT
iptables -P FORWARD ACCEPT

# Configurar regras de NAT
iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE

# Permitir tráfego de entrada na porta 3128 (Squid)
iptables -A INPUT -p tcp --dport 3128 -j ACCEPT

# Bloquear tráfego não solicitado
iptables -A INPUT -m state --state RELATED,ESTABLISHED -j ACCEPT

# Regra de log (opcional)
iptables -A INPUT -j LOG --log-prefix "iptables-input: "


