# Basit Sanal Makine Kurulumu (VirtualBox + Ubuntu Server)

Bu proje, **VirtualBox** üzerinde **Ubuntu Server** kurulumunu, **SSH erişimini** ve temel güvenlik ayarlarını içerir.  
**Yapan:** Mustafa Kerem Süt — **Tarih:** 2025-09-18

## 🎯 Amaç
- Hızlı şekilde Ubuntu Server VM kurmak
- SSH üzerinden yönetim sağlamak
- Temel güvenlik: kullanıcı/sudo, UFW
- Kurulum sonrası testleri belgelemek

## 🧩 Yapılanlar (Özet)
- VirtualBox'ta `lab-ubuntu` adında VM oluşturuldu (2 vCPU, 2 GB RAM, 20 GB disk).
- Ubuntu Server LTS kuruldu, **OpenSSH server** etkinleştirildi.
- `devuser` oluşturulup **sudo** grubuna eklendi.
- Güncellemeler yapıldı; `curl`, `vim`, `htop`, `ufw` kuruldu.
- UFW ile **OpenSSH** izni verildi ve firewall aktif edildi.
- Testler çalıştırılıp çıktılar `outputs/` klasörüne kaydedildi.

> **Not:** Test çıktıları placeholder olarak eklendi. Kendi VM'nde komutları çalıştırıp dosyaları **üzerine yaz** (aşağıdaki komutlarla).

## 📁 Proje Yapısı
```
.
├── README.md
├── docs/
│   ├── KURULUM_ADIMLARI.md
│   └── PROJE_RAPORU.md
├── images/                 # ekran görüntüleri buraya
├── outputs/                # komut çıktıları burada
└── scripts/
    ├── create_user.sh
    ├── post_install.sh
    └── ufw_setup.sh
```

## 🚀 Hızlı Başlangıç
1) VirtualBox'ta yeni VM oluştur, Ubuntu ISO'yu bağla ve kurulumu tamamla.  
2) VM içinde (konsol/SSH):  
```bash
sudo ./scripts/post_install.sh
sudo ./scripts/create_user.sh devuser
sudo ./scripts/ufw_setup.sh
```
3) Test & kanıtları topla:  
```bash
hostnamectl | tee outputs/hostnamectl.txt
ip a | tee outputs/ip_a.txt
ss -tulpn | head -n 20 | tee outputs/listening.txt
sudo ufw status verbose | tee outputs/ufw.txt
ping -c 2 8.8.8.8 | tee outputs/ping_google_dns.txt
```
4) Ekran görüntülerini `images/` altına at ve commit et.

## 📝 CV'ye Tek Satır
> *VirtualBox üzerinde Ubuntu Server kurulumunu tamamlayıp SSH erişimi ve temel güvenlik yapılandırmalarını gerçekleştirdim; test çıktıları ve kurulum adımlarını belgeledim.*
