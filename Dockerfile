FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY tochka-board-source.tar.gz /tmp/tochka-board-source.tar.gz
RUN tar -xzf /tmp/tochka-board-source.tar.gz -C /src
RUN dotnet restore server/BoardServer.csproj
RUN dotnet publish server/BoardServer.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app/publish .
COPY --from=build /src/index.html /src/styles.css /src/app.js /app/
ENV ASPNETCORE_ENVIRONMENT=Production
ENTRYPOINT ["dotnet", "BoardServer.dll"]
