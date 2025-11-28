# Build stage
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["InfinionDevOps.csproj", "./"]
RUN dotnet restore "InfinionDevOps.csproj"
COPY . .
RUN dotnet build "InfinionDevOps.csproj" -c Release -o /app/build

# Publish stage
FROM build AS publish
RUN dotnet publish "InfinionDevOps.csproj" -c Release -o /app/publish

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
EXPOSE 8080
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "InfinionDevOps.dll"]
