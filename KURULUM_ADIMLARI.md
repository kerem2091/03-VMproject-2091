# Kurulum Adımları (Tam Liste)

1. **VirtualBox** kuruldu.
2. Yeni VM oluşturuldu:
   - Name: lab-ubuntu
   - Type/Version: Linux / Ubuntu (64-bit)
   - Memory: 2048 MB, CPU: 2 vCPU
   - Disk: 20 GB (VDI, dynamically allocated)
   - Network: NAT (başlangıç), gerekirse Bridged
3. **Ubuntu Server LTS** ISO bağlanıp kurulum yapıldı.
4. Kurulum sırasında **OpenSSH server** seçildi.
5. İlk açılışta paket güncellemeleri yapıldı.
6. `devuser` oluşturuldu ve sudo yetkisi verildi.
7. **UFW** aktif edilip `OpenSSH` kuralı eklendi.
8. Testler çalıştırıldı; çıktı dosyaları `outputs/` klasörüne kaydedildi.
