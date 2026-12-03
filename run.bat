@echo off
echo ============================================
echo  TAX ADMINISTRATION - BUILD AND RUN
echo ============================================

set SRC=src
set OUT=out
set MAIN=com.auca.main.Main

:: Clean and recreate output directory
if exist "%OUT%" rmdir /s /q "%OUT%"
mkdir "%OUT%"

echo [1/6] Compiling exceptions...
javac -encoding UTF-8 -d "%OUT%" ^
  "%SRC%\com\auca\exceptions\ValidationException.java" ^
  "%SRC%\com\auca\exceptions\DuplicateRecordException.java" ^
  "%SRC%\com\auca\exceptions\RecordNotFoundException.java" ^
  "%SRC%\com\auca\exceptions\PrerequisiteMissingException.java" ^
  "%SRC%\com\auca\exceptions\InvalidTaxPeriodException.java" ^
  "%SRC%\com\auca\exceptions\InvalidTaxCalculationException.java" ^
  "%SRC%\com\auca\exceptions\OverpaymentException.java" ^
  "%SRC%\com\auca\exceptions\UnauthorizedApprovalException.java" ^
  "%SRC%\com\auca\exceptions\InvalidStatusTransitionException.java"
if %errorlevel% neq 0 ( echo FAILED at exceptions & pause & exit /b 1 )

echo [2/6] Compiling interfaces...
javac -encoding UTF-8 -cp "%OUT%" -d "%OUT%" ^
  "%SRC%\com\auca\interfaces\Identifiable.java" ^
  "%SRC%\com\auca\interfaces\Validatable.java"
if %errorlevel% neq 0 ( echo FAILED at interfaces & pause & exit /b 1 )

echo [3/6] Compiling abstract classes...
javac -encoding UTF-8 -cp "%OUT%" -d "%OUT%" ^
  "%SRC%\com\auca\abstracts\TaxParty.java" ^
  "%SRC%\com\auca\abstracts\RegisteredTaxpayer.java"
if %errorlevel% neq 0 ( echo FAILED at abstracts & pause & exit /b 1 )

echo [4/6] Compiling concrete classes (taxpayers, officer, taxtype)...
javac -encoding UTF-8 -cp "%OUT%" -d "%OUT%" ^
  "%SRC%\com\auca\individualtaxpayer\IndividualTaxpayer.java" ^
  "%SRC%\com\auca\corporatetaxpayer\CorporateTaxpayer.java" ^
  "%SRC%\com\auca\revenueofficer\RevenueOfficer.java" ^
  "%SRC%\com\auca\taxtype\TaxType.java"
if %errorlevel% neq 0 ( echo FAILED at concrete classes & pause & exit /b 1 )

echo [5/6] Compiling transaction classes...
javac -encoding UTF-8 -cp "%OUT%" -d "%OUT%" ^
  "%SRC%\com\auca\taxobligation\TaxObligation.java" ^
  "%SRC%\com\auca\taxdeclaration\TaxDeclaration.java" ^
  "%SRC%\com\auca\taxassessment\TaxAssessment.java" ^
  "%SRC%\com\auca\taxpayment\TaxPayment.java" ^
  "%SRC%\com\auca\penalty\Penalty.java" ^
  "%SRC%\com\auca\taxrefund\TaxRefund.java" ^
  "%SRC%\com\auca\taxclearance\TaxClearance.java"
if %errorlevel% neq 0 ( echo FAILED at transaction classes & pause & exit /b 1 )

echo [6/6] Compiling Main...
javac -encoding UTF-8 -cp "%OUT%" -d "%OUT%" ^
  "%SRC%\com\auca\main\Main.java"
if %errorlevel% neq 0 ( echo FAILED at Main & pause & exit /b 1 )

echo.
echo ============================================
echo  BUILD SUCCESSFUL - Starting application...
echo ============================================
echo.
java -cp "%OUT%" %MAIN%
