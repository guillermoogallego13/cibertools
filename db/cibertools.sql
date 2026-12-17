-- cibertools.sql - Base de datos de Cibertools (P14, apartado 3)
-- Lo ejecuta PostgreSQL solo la primera vez que arranca con el volumen vacío
-- (todo lo que hay en /docker-entrypoint-initdb.d/ se lanza sobre la base de datos POSTGRES_DB)

CREATE TABLE herramienta (
    numero       INTEGER      PRIMARY KEY,                         -- número atómico
    simbolo      VARCHAR(3)   NOT NULL UNIQUE,                     -- p. ej. Nm
    nombre       VARCHAR(60)  NOT NULL,
    familia      VARCHAR(20)  NOT NULL CHECK (familia IN
                 ('reconocimiento','web','explotacion','contrasenas','inalambricas',
                  'red','deteccion','forense','bastionado','cripto')),
    grupo        SMALLINT     NOT NULL CHECK (grupo BETWEEN 1 AND 18),   -- columna
    periodo      SMALLINT     NOT NULL CHECK (periodo BETWEEN 1 AND 7),  -- fila
    descripcion  TEXT,
    url          VARCHAR(200),
    licencia     VARCHAR(40),
    creado       TIMESTAMP    NOT NULL DEFAULT now(),
    UNIQUE (grupo, periodo)                                         -- una herramienta por casilla
);

INSERT INTO herramienta (numero, simbolo, nombre, familia, grupo, periodo, descripcion, url, licencia) VALUES
(1, 'Nm', 'Nmap', 'reconocimiento', 1, 1, 'Escáner de puertos y servicios; detecta versiones y sistema operativo.', 'https://nmap.org', 'GPL'),
(2, 'Ws', 'Wireshark', 'red', 18, 1, 'Analizador de tráfico: captura paquetes y los desglosa por protocolo.', 'https://www.wireshark.org', 'GPL'),
(3, 'Ms', 'Masscan', 'reconocimiento', 1, 2, 'Escáner de puertos masivo, capaz de recorrer rangos enormes en minutos.', 'https://github.com/robertdavidgraham/masscan', 'AGPL'),
(4, 'Sh', 'Shodan', 'reconocimiento', 2, 2, 'Buscador de dispositivos y servicios expuestos en Internet.', 'https://www.shodan.io', 'Comercial'),
(5, 'Bp', 'Burp Suite', 'web', 13, 2, 'Proxy de interceptación para auditar aplicaciones web.', 'https://portswigger.net/burp', 'Comercial'),
(6, 'Zp', 'ZAP', 'web', 14, 2, 'Proxy y escáner web de código abierto (antes OWASP ZAP).', 'https://www.zaproxy.org', 'Apache 2.0'),
(7, 'Sq', 'sqlmap', 'web', 15, 2, 'Detecta y explota inyecciones SQL de forma automática.', 'https://sqlmap.org', 'GPL'),
(8, 'Nk', 'Nikto', 'web', 16, 2, 'Escáner de servidores web: ficheros peligrosos, versiones y malas configuraciones.', 'https://github.com/sullo/nikto', 'GPL'),
(9, 'Gb', 'Gobuster', 'web', 17, 2, 'Fuerza bruta de directorios, subdominios y virtual hosts.', 'https://github.com/OJ/gobuster', 'Apache 2.0'),
(10, 'Ff', 'ffuf', 'web', 18, 2, 'Fuzzer web muy rápido escrito en Go.', 'https://github.com/ffuf/ffuf', 'MIT'),
(11, 'Th', 'theHarvester', 'reconocimiento', 1, 3, 'Recopila correos, subdominios e IPs de fuentes públicas (OSINT).', 'https://github.com/laramies/theHarvester', 'GPL'),
(12, 'Mg', 'Maltego', 'reconocimiento', 2, 3, 'Análisis gráfico de relaciones entre personas, dominios e infraestructuras.', 'https://www.maltego.com', 'Comercial'),
(13, 'Mf', 'Metasploit', 'explotacion', 13, 3, 'Framework de explotación con cientos de módulos y payloads.', 'https://www.metasploit.com', 'BSD'),
(14, 'Hy', 'Hydra', 'contrasenas', 14, 3, 'Ataques de fuerza bruta en línea contra SSH, FTP, HTTP y otros.', 'https://github.com/vanhauser-thc/thc-hydra', 'AGPL'),
(15, 'Jr', 'John the Ripper', 'contrasenas', 15, 3, 'Cracker de hashes de contraseñas fuera de línea.', 'https://www.openwall.com/john/', 'GPL'),
(16, 'Hc', 'Hashcat', 'contrasenas', 16, 3, 'Cracker de hashes acelerado por GPU.', 'https://hashcat.net/hashcat/', 'MIT'),
(17, 'Nx', 'NetExec', 'explotacion', 17, 3, 'Navaja suiza para auditar redes Windows y Active Directory.', 'https://github.com/Pennyw0rth/NetExec', 'BSD'),
(18, 'Rs', 'Responder', 'explotacion', 18, 3, 'Envenenador LLMNR/NBT-NS para capturar hashes en la red local.', 'https://github.com/lgandx/Responder', 'GPL'),
(19, 'Am', 'Amass', 'reconocimiento', 1, 4, 'Enumeración de subdominios y mapa de la superficie de ataque.', 'https://github.com/owasp-amass/amass', 'Apache 2.0'),
(20, 'Rn', 'Recon-ng', 'reconocimiento', 2, 4, 'Framework modular de reconocimiento OSINT.', 'https://github.com/lanmaster53/recon-ng', 'GPL'),
(21, 'Ac', 'Aircrack-ng', 'inalambricas', 3, 4, 'Suite de auditoría de redes wifi: captura y crackeo de claves.', 'https://www.aircrack-ng.org', 'GPL'),
(22, 'Ki', 'Kismet', 'inalambricas', 4, 4, 'Detector de redes inalámbricas, sniffer e IDS wifi.', 'https://www.kismetwireless.net', 'GPL'),
(23, 'Bc', 'Bettercap', 'inalambricas', 5, 4, 'Framework de ataques MITM en redes cableadas, wifi y Bluetooth.', 'https://www.bettercap.org', 'GPL'),
(24, 'Td', 'tcpdump', 'red', 6, 4, 'Captura de paquetes en línea de comandos.', 'https://www.tcpdump.org', 'BSD'),
(25, 'Zk', 'Zeek', 'deteccion', 7, 4, 'Monitor de seguridad de red que genera registros de cada conexión.', 'https://zeek.org', 'BSD'),
(26, 'Su', 'Suricata', 'deteccion', 8, 4, 'IDS/IPS de alto rendimiento basado en firmas.', 'https://suricata.io', 'GPL'),
(27, 'Sn', 'Snort', 'deteccion', 9, 4, 'IDS/IPS clásico de Cisco basado en reglas.', 'https://www.snort.org', 'GPL'),
(28, 'Wz', 'Wazuh', 'deteccion', 10, 4, 'SIEM y XDR de código abierto con agentes en los equipos.', 'https://wazuh.com', 'GPL'),
(29, 'Fb', 'fail2ban', 'bastionado', 11, 4, 'Banea IPs que fallan el inicio de sesión repetidamente.', 'https://github.com/fail2ban/fail2ban', 'GPL'),
(30, 'Ly', 'Lynis', 'bastionado', 12, 4, 'Auditoría de bastionado de sistemas Linux.', 'https://cisofy.com/lynis/', 'GPL'),
(31, 'Vo', 'Volatility', 'forense', 13, 4, 'Análisis forense de volcados de memoria RAM.', 'https://volatilityfoundation.org', 'VSL'),
(32, 'Au', 'Autopsy', 'forense', 14, 4, 'Plataforma gráfica de análisis forense de discos.', 'https://www.autopsy.com', 'Apache 2.0'),
(33, 'Yr', 'YARA', 'forense', 15, 4, 'Reglas para identificar y clasificar malware.', 'https://virustotal.github.io/yara/', 'BSD'),
(34, 'Gh', 'Ghidra', 'forense', 16, 4, 'Suite de ingeniería inversa de la NSA.', 'https://ghidra-sre.org', 'Apache 2.0'),
(35, 'R2', 'radare2', 'forense', 17, 4, 'Framework de ingeniería inversa en terminal.', 'https://rada.re', 'LGPL'),
(36, 'Bh', 'BloodHound', 'explotacion', 18, 4, 'Mapea las rutas de ataque en Active Directory con grafos.', 'https://github.com/SpecterOps/BloodHound', 'Apache 2.0'),
(37, 'Kp', 'KeePassXC', 'cripto', 1, 5, 'Gestor de contraseñas local y cifrado.', 'https://keepassxc.org', 'GPL'),
(38, 'Vc', 'VeraCrypt', 'cripto', 2, 5, 'Cifrado de discos y volúmenes.', 'https://www.veracrypt.fr', 'Apache 2.0'),
(39, 'Gp', 'GnuPG', 'cripto', 3, 5, 'Cifrado y firma de ficheros y correos con OpenPGP.', 'https://gnupg.org', 'GPL'),
(40, 'Os', 'OpenSSL', 'cripto', 4, 5, 'Biblioteca y herramienta de TLS, certificados y cifrado.', 'https://www.openssl.org', 'Apache 2.0'),
(41, 'Wg', 'WireGuard', 'cripto', 5, 5, 'VPN moderna, sencilla y rápida.', 'https://www.wireguard.com', 'GPL'),
(42, 'Ov', 'OpenVPN', 'cripto', 6, 5, 'VPN clásica basada en TLS.', 'https://openvpn.net', 'GPL'),
(43, 'Tv', 'Trivy', 'bastionado', 7, 5, 'Escáner de vulnerabilidades de imágenes Docker y dependencias.', 'https://trivy.dev', 'Apache 2.0'),
(44, 'Ow', 'OpenVAS', 'bastionado', 8, 5, 'Escáner de vulnerabilidades de red (Greenbone).', 'https://www.openvas.org', 'GPL'),
(45, 'Cs', 'CrowdSec', 'bastionado', 9, 5, 'IPS colaborativo que comparte IPs maliciosas entre usuarios.', 'https://www.crowdsec.net', 'MIT');
