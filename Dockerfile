FROM mcr.microsoft.com/dotnet/sdk:10.0-alpine AS build
WORKDIR /src
COPY WeblinesApp.csproj ./
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /out --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0-alpine
WORKDIR /app
# PORT replaces the image default (ASPNETCORE_HTTP_PORTS=8080); see Program.cs.
ENV PORT=3000 ASPNETCORE_HTTP_PORTS= DOTNET_CLI_TELEMETRY_OPTOUT=1
COPY --from=build /out .
# The .NET images ship a non-root "app" user.
USER $APP_UID
EXPOSE 3000
ENTRYPOINT ["dotnet", "WeblinesApp.dll"]
