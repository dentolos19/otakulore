set dotenv-load
set dotenv-filename := dotenv_file
set dotenv-override

environment := ""
dotenv_file := if environment == "" { ".env" } else { ".env." + environment }

framework := if os() == "windows" { "net8.0-windows10.0.19041.0" } else { "net8.0-android" }

setup: install

install:
    dotnet restore

start:
    dotnet run --project src/Otakulore --framework {{ quote(framework) }}

build:
    dotnet build

check:
    dotnet format
    dotnet build
