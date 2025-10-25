# استخدم بيئة ASP.NET Framework 4.8
FROM mcr.microsoft.com/dotnet/framework/aspnet:4.8-windowsservercore-ltsc2019

# تحديد مجلد العمل داخل السيرفر
WORKDIR /inetpub/wwwroot

# نسخ كل ملفات المشروع
COPY . .

# فتح المنفذ 80
EXPOSE 80