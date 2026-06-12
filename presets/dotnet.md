## Stack
- Backend: .NET 9 (ASP.NET Core), EF Core
- Tests: xUnit + FluentAssertions
- Data: PostgreSQL / SQL Server

## Commands
```bash
dotnet build
dotnet test                          # ALWAYS run before claiming done
dotnet format --verify-no-changes    # lint
dotnet run --project src/Api
```

## Conventions
- Nullable reference types ON; treat warnings as errors.
- Async all the way: no `.Result`/`.Wait()`.
- DI registrations live in `*/DependencyInjection.cs` extension methods.
