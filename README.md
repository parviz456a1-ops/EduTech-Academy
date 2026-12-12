# EduTech Academy

Node.js əsasında hazırlanmış, Azərbaycan, ingilis və rus dillərini dəstəkləyən ingilis dili tədris platformasının ilkin versiyasıdır. Xarici Node paketləri tələb etmir.

## Yerli işə salma

1. Node.js 20 və ya daha yeni versiyanı quraşdırın.
2. `Open EduTech Academy.bat` faylını açın və ya `npm start` icra edin.
3. Brauzerdə `http://localhost:3000` ünvanını açın.

İlk işə salınmada dərslər və suallar `data.json` faylına yazılır. Qeydiyyat, giriş, scrypt ilə şifrə heşlənməsi, sessiya kukisi, CEFR yerləşdirmə imtahanı, dərs ardıcıllığı və 85% yekun imtahan qaydası işləkdir. Hesab təsdiqlənməsi hazırda yalnız demo rejimindədir: e-poçt/SMS göndərişi qurulmayıb və interfeys bunu açıq bildirir.

## İmkanlar

- Telefon, planşet və kompüterə uyğun ana səhifə, kurs bölmələri və 8 slaydlı şəkil karuseli.
- AZ / EN / RU tərcümələr, yadda saxlanan dil seçimi, avtomatik və əl ilə işıq/tünd rejim.
- A1–C2 səviyyələri, yerləşdirmə testi, dərs ardıcıllığı və irəliləyişin saxlanması.
- Səviyyə imtahanı, 85% keçid həddi və sertifikat qeydi.
- Tələbə, müəllim və administrator üçün ilkin panel interfeysi.

## İnternetdə yerləşdirmə

`render.yaml` Render üçün Blueprint konfiqurasiyasıdır. Frankfurt regionunda Node servisi başladır, `/healthz` ilə yoxlayır və məlumatları 1 GB davamlı diskə yazır. Render-in adi fayl sistemi yenidən başladıqda təmizləndiyindən disk konfiqurasiyası məlumatların saxlanması üçün vacibdir. Bu quruluş Render-in pullu `0.5c-512mb` planından istifadə edir; hazırkı qiymət təxminən $7/ay + 1 GB disk üçün $0.25/ay, əlavə istifadə xərcləri ola bilər. Xidməti yaratmazdan əvvəl Render panelində məbləği təsdiqləyin. [Plan qiymətləri](https://render.com/pricing) · [Davamlı disk qaydaları](https://render.com/docs/disks)

`.gitignore` yerli `.env` və `data.json` fayllarını Git-ə əlavə olunmaqdan qoruyur. Hazırda lokal bazada bir şagird hesabı və irəliləyiş məlumatı var. Onlar avtomatik yayıma daxil edilmir; hostinqdəki bazaya ayrıca, təsdiqlənmiş köçürmə tələb olunur. Mövcud hesabsız başlasa, hostinqdəki versiyada istifadəçilər yenidən qeydiyyatdan keçməlidir.

Server `DATA_FILE` dəyişəni ilə hostinqdəki davamlı fayla yazır, istehsal mühitində HTTPS üçün `Secure` sessiya kukisi qoyur və platformanın verdiyi `PORT`-da dinləyir. Digər tələbələri dəvət etməzdən əvvəl real e-poçt/telefon təsdiqi və hesab məlumatlarının emalı konfiqurasiya edilməlidir.
