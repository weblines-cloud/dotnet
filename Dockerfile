FROM mcr.microsoft.com/dotnet/sdk:10.0-alpine AS build
WORKDIR /src
COPY WeblinesApp.csproj ./
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /out --no-restore

# The -extra image adds ICU and time zone data: cultures such as fa-IR
# (Persian calendar, number formats) and TimeZoneInfo work.
FROM mcr.microsoft.com/dotnet/aspnet:10.0-alpine-extra
WORKDIR /app
# PORT replaces the image default (ASPNETCORE_HTTP_PORTS=8080); see Program.cs.
# FORWARDEDHEADERS: the platform proxy ends HTTPS; with this on, Request.Scheme
# is https and the client IP is the visitor's, so redirects and links use https.
ENV PORT=3000 ASPNETCORE_HTTP_PORTS= DOTNET_CLI_TELEMETRY_OPTOUT=1 \
    ASPNETCORE_FORWARDEDHEADERS_ENABLED=true
COPY --from=build /out .
# The .NET images ship a non-root "app" user.
USER $APP_UID
EXPOSE 3000
ENTRYPOINT ["dotnet", "WeblinesApp.dll"]
