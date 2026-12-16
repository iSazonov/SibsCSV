# PowerShell CSV cmdlets

The repository contains a PowerShell module with _optimized_ version of CSV cmdlets (`Import-Csv`/`ConvertFrom-Csv`, `Export-Csv`/`ConvertTo-Csv`) from `Microsoft.PowerShell.Utility` standard module.

| Cmdlet | Time Win | Mem Win |
| --- | :---: | :---: |
| `Import-Csv` | ~20% | ~9% |
| `ConvertFrom-Csv` | ~16% | ~32% |

`Import-Csv` is even faster in version 1.1.0 (state machine) - ~30%.

## Versions

1. Version 1.0.1

- Only extra allocations are removed.

1. Version 1.1.0

- The parser has been rewritten as a state machine. This made the parser simpler and more reliable (and faster), and it will also make it easier to make changes in the future.

## Build module

```cmd
dotnet build
```

or

```cmd
dotnet build -c Release
```

## Usage

Install `SibsCSV` module from `distrib\Module` folder. Then import:

```pwsh
Import-Module SibsCSV
```

## Run Pester tests

```cmd
runtests.cmd
```

or for standard `Microsoft.PowerShell.Utility` module

```cmd
runtests.cmd -orig
```

## Run performance tests

```pwsh
cd .\perf
./Measure-CmdletPerf.ps1
```

### Example performance results for SibsCVS v1.0.0

|Test                     |AvgTime_ms |AvgTime_Ratio |Allocated_MB |Alloc_Ratio |Gen0_Collects |Gen1_Collects |Gen2_Collects|
|----                     |----------:|-------------:|------------:|:----------:|:------------:|:------------:|:-----------:|
|Built-in Import-Csv      |   1293.65 |          100 |      229.85 |        100 |        38.20 |        19.20 |         0.40|
|SibsCSV Import-Csv       |   1032.67 |           80 |      210.27 |         91 |        35.20 |        17.60 |         0.60|
|Built-in ConvertFrom-Csv |   4764.30 |          100 |     1410.93 |        100 |       235.60 |        57.80 |         0.60|
|SibsCSV ConvertFrom-Csv  |   4018.91 |           84 |      956.86 |         68 |       159.80 |        40.00 |         0.60|

### Example performance results for SibsCVS v1.1.0 (state machine parser)

|Test                     |AvgTime_ms |AvgTime_Ratio |Allocated_MB |Alloc_Ratio |Gen0_Collects |Gen1_Collects |Gen2_Collects|
|----                     |----------:|-------------:|------------:|:----------:|:------------:|:------------:|:-----------:|
|Built-in Import-Csv      |   1288.53 |          100 |      229.86 |        100 |        40.60 |        21.60 |         2.80|
|SibsCSV Import-Csv       |    900.70 |           70 |      210.26 |         91 |        36.20 |        18.60 |         1.60|
|Built-in ConvertFrom-Csv |   4597.95 |          100 |     1411.01 |        100 |       236.80 |        59.00 |         1.80|
|SibsCSV ConvertFrom-Csv  |   3816.32 |           83 |      956.89 |         68 |       162.00 |        41.40 |         2.80|
