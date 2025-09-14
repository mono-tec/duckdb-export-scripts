@echo off
@setlocal enabledelayedexpansion

@rem === 設定（必要に応じて書き換え） =========================
@set DUCKDB_EXE=duckdb.exe
@set DB=C:\data\temp_pagila.duckdb
@set SQL_MONTH=C:\data\export_month.sql
@set SQL_PART=C:\data\export_partition.sql
@set LOG=C:\data\logs\duckdb_export.log
@rem ============================================================

if not exist "C:\export" mkdir "C:\export"

if not exist "%DB%" (
  echo [ERROR] DB not found: %DB%
  exit /b 1
)

if not exist "%SQL_MONTH%" (
  echo [ERROR] SQL not found: %SQL_MONTH%
  exit /b 1
)
if not exist "%SQL_PART%" (
  echo [ERROR] SQL not found: %SQL_PART%
  exit /b 1
)

if not exist "%LOG%" (
  for %%d in ("%LOG%") do if not exist "%%~dpd" mkdir "%%~dpd"
  type nul > "%LOG%"
)

@set FAIL=0

@echo -------------------------------------------------->> "%LOG%"
@echo [!date! !time!] monthly start>> "%LOG%"
"%DUCKDB_EXE%" "%DB%" < "%SQL_MONTH%" >> "%LOG%" 2>&1
if errorlevel 1 (
  echo [!date! !time!] monthly FAILED (errorlevel !errorlevel!)>> "%LOG%"
  set FAIL=1
) else (
  echo [!date! !time!] monthly OK>> "%LOG%"
)

@echo -------------------------------------------------->> "%LOG%"
@echo [!date! !time!] partition start>> "%LOG%"
"%DUCKDB_EXE%" "%DB%" < "%SQL_PART%" >> "%LOG%" 2>&1
if errorlevel 1 (
  echo [!date! !time!] partition FAILED (errorlevel !errorlevel!)>> "%LOG%"
  set FAIL=1
) else (
  echo [!date! !time!] partition OK>> "%LOG%"
)

@echo [!date! !time!] DONE>> "%LOG%"
@endlocal 
@exit /b %FAIL%