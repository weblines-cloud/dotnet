# .NET starter

[![Deploy on Weblines](https://img.shields.io/badge/Deploy%20on-Weblines-25e07a?style=for-the-badge)](https://console.weblines.ir/deploy?repo=https://github.com/weblines-cloud/dotnet)

A minimal ASP.NET Core minimal API on .NET 10 (LTS), ready to deploy on [Weblines Cloud](https://weblines.ir).

- Listens on `0.0.0.0` and the `PORT` env var (default `3000`), which is what Weblines expects.
- `GET /health` answers `200` for health checks.
- Builds from the `Dockerfile` in this repo.
- Built with `dotnet publish` on the SDK image, run on the `aspnet` Alpine `-extra` image, which has ICU and time zone data: `fa-IR` (Persian calendar, number formats) and `TimeZoneInfo` work.
- Forwarded headers are on (`ASPNETCORE_FORWARDEDHEADERS_ENABLED`): behind the platform's HTTPS, `Request.Scheme` is `https` and the client IP is the visitor's.
- Runs as the image's non-root `app` user.
- Rename `WeblinesApp` in the `.csproj` and the `Dockerfile` together.

## Deploy

Click **Deploy on Weblines** above, or in the console: **New service → Custom app → Git repo**, paste `https://github.com/weblines-cloud/dotnet`, keep port `3000`.

## Run locally

```bash
dotnet run
```

---

<div dir="rtl">

## قالبِ ‏.NET

قالبِ آماده‌ی ASP.NET Core (minimal API) روی ‏.NET 10 (LTS) برای دیپلوی روی [ابر وب‌لاینز](https://weblines.ir).

- روی `0.0.0.0` و پورتِ متغیرِ `PORT` گوش می‌دهد (پیش‌فرض `3000`)؛ همان چیزی که وب‌لاینز انتظار دارد.
- مسیرِ `/health` برای بررسیِ سلامت جوابِ `200` می‌دهد.
- با `Dockerfile` ِ همین ریپو build می‌شود.
- با `dotnet publish` روی image ِ SDK ساخته و روی image ِ `aspnet` ِ Alpine از نوعِ `-extra` اجرا می‌شود که ICU و اطلاعاتِ منطقه‌ی زمانی دارد؛ پس فرهنگِ `fa-IR` (تقویمِ شمسی، قالبِ اعداد) و `TimeZoneInfo` کار می‌کنند.
- هدرهای پروکسی روشن است (`ASPNETCORE_FORWARDEDHEADERS_ENABLED`)؛ پشتِ HTTPS ِ پلتفرم، `Request.Scheme` برابرِ `https` است و IP ِ کاربر درست خوانده می‌شود.
- با کاربرِ غیر root ِ `app` اجرا می‌شود.
- اگر اسمِ `WeblinesApp` را عوض می‌کنید، در `.csproj` و `Dockerfile` با هم عوض کنید.

### دیپلوی

روی دکمه‌ی **Deploy on Weblines** بزنید، یا در کنسول: **سرویس جدید ← اپلیکیشن ← گیت**، آدرسِ `https://github.com/weblines-cloud/dotnet` را بدهید و پورت را `3000` بگذارید.

</div>
