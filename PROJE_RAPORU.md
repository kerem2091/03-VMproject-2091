# PROJE RAPORU

- **Başlık:** VirtualBox + Ubuntu Server Kurulumu
- **Yapan:** Mustafa Kerem Süt
- **Tarih:** 2025-09-18

## 1) Amaç
Ubuntu Server sanal makinesi kurup SSH ve temel güvenlik ayarlarını yapmak.

## 2) Adımlar
`docs/KURULUM_ADIMLARI.md` dökümanında detaylı.

## 3) Test & Doğrulama
- `hostnamectl` → çıktısı: `outputs/hostnamectl.txt`
- `ip a` → çıktısı: `outputs/ip_a.txt`
- `ss -tulpn` → çıktısı: `outputs/listening.txt`
- `ufw status verbose` → çıktısı: `outputs/ufw.txt`
- `ping -c 2 8.8.8.8` → çıktısı: `outputs/ping_google_dns.txt`

## 4) Sonuç
Kurulum tamamlandı, SSH erişimi ve UFW yapılandırması doğrulandı.

## 5) Sonraki Adımlar
- Bridged network denemesi
- cloud-init veya Vagrant ile otomatik kurulum
