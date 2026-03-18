# OpenVPN
회사 내부망 접속 등을 원활하게 하기 위해 Synology Server에서 지원하는 OpenVPN을  설정하는 방법을 정리하였음.

# HOWTO

## VPNConfig.ovpn 설정
접속할 Synology Server의 IP 주소 기록이 필요함. `YOURSERVER_IP` 항목을 외부 IP 주소로 교체. (Router 아래에 연결되어 있다면 Router의 IP 주소. 단, Router 에서는 Port Fowarding이 되어 있어야함.)

```
remote YOURSERVER_IP 1194
```

아래 2가지 항목 `redirect-gateway`, `dhcp-option`도 주석을 제거하여 활성화.
```
# If redirect-gateway is enabled, the client will redirect it's
# default network gateway through the VPN.
# It means the VPN connection will firstly connect to the VPN Server
# and then to the internet.
# (Please refer to the manual of OpenVPN for more information.)

redirect-gateway def1

# dhcp-option DNS: To set primary domain name server address.
# Repeat this option to set secondary DNS server addresses.

dhcp-option DNS 192.168.1.1
```

## 인증서
Synology 에서는 `.pem` 형식의 인증서를 출력하나, OpenVPN Connect 에서는 이 확장자의 파일을 읽어들이지 않음. 따라서, OpenVPN configuartion 파일에 인증서 내용을 모두 포함하도록 수정하는 과정이 필요.

```
cert.pem
privkey.pem
```

인증서 내보내기를 하면 위 2개의 파일이 생성되는데, 텍스트 파일 내부에는 암호화 텍스트가 포함되어 있음. 이를 `VPNConfig.ovpn`에 아래와 같이 추가해준다.

```
<cert>
-----BEGIN CERTIFICATE-----

-----END CERTIFICATE-----
</cert>
<key>
-----BEGIN RSA PRIVATE KEY-----

-----END RSA PRIVATE KEY-----
</key>
