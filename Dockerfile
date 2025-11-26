FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
EXPOSE 80
EXPOSE 443

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /app
COPY src .

# Restaurar dependencias
RUN dotnet restore "UserApi.Api/UserApi.Api.csproj"

# Build
WORKDIR "/app/UserApi.Api"
RUN dotnet build "UserApi.Api.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "UserApi.Api.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "UserApi.Api.dll"]
