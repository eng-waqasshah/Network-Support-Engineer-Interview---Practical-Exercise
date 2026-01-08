# 2026-01-07 22:44:41 by RouterOS 7.20.6
# system id = hSbz6xbROdJ
#
/interface bridge
add name=bridge1
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
/interface list
add name=WAN
add name=LAN
/ip hotspot profile
add dns-name=MYHOTSPOT.net hotspot-address=192.168.89.1 name=hsprof1
add dns-name=hotspot.local hotspot-address=192.168.89.1 name=hsprof2
add dns-name=hotspot.local hotspot-address=192.168.88.1 name=hsprof3
/ip pool
add name=dhcp_pool0 ranges=\
    192.168.1.1-192.168.1.28,192.168.1.30-192.168.1.254
add name=dhcp_pool1 ranges=\
    192.168.1.1-192.168.1.28,192.168.1.30-192.168.1.254
add name=hs-pool-3 ranges=192.168.88.2-192.168.88.254
/ip dhcp-server
add address-pool=dhcp_pool1 interface=bridge1 name=dhcp1
add address-pool=hs-pool-3 interface=ether2 name=dhcp2
/ip hotspot
add address-pool=hs-pool-3 disabled=no interface=ether2 name=hotspot1 \
    profile=hsprof3
/interface list member
add interface=ether1 list=WAN
add interface=bridge1 list=LAN
/ip address
add address=192.168.1.2/24 interface=bridge1 network=192.168.1.0
add address=192.168.88.1/24 interface=ether2 network=192.168.88.0
/ip dhcp-client
add interface=ether1
/ip dhcp-server network
add address=192.168.1.0/24 gateway=192.168.1.29
add address=192.168.88.0/24 comment="hotspot network" gateway=192.168.88.1
add address=192.168.89.0/24 comment="hotspot network" gateway=192.168.89.1
/ip dns
set servers=8.8.8.8
/ip firewall filter
add action=passthrough chain=unused-hs-chain comment=\
    "place hotspot rules here" disabled=yes
add action=drop chain=forward comment="Block HTTPS to 1.1.1.1\r\
    \n" dst-address-list=1.1.1.1 dst-port=443 protocol=tcp
/ip firewall nat
add action=passthrough chain=unused-hs-chain comment=\
    "place hotspot rules here" disabled=yes
add action=masquerade chain=srcnat out-interface-list=WAN
add action=masquerade chain=srcnat comment="masquerade hotspot network" \
    src-address=192.168.89.0/24
add action=masquerade chain=srcnat comment="masquerade hotspot network" \
    src-address=192.168.89.0/24
add action=masquerade chain=srcnat comment="masquerade hotspot network" \
    src-address=192.168.88.0/24
/ip hotspot user
add name=admin
/ip service
set ssh address=0.0.0.0/0
/radius
add address=35.227.71.209 service=hotspot
add address=35.227.71.209 service=hotspot
add address=35.227.71.209 service=hotspot
