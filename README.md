# Tax Administration Management System

A console-based Tax Administration Management System built in Java, demonstrating core OOP principles.

## Architecture

- **2 Interfaces**: `Identifiable`, `Validatable`
- **2 Abstract Classes**: `TaxParty`, `RegisteredTaxpayer`
- **11 Concrete Classes**: `IndividualTaxpayer`, `CorporateTaxpayer`, `RevenueOfficer`, `TaxType`, `TaxObligation`, `TaxDeclaration`, `TaxAssessment`, `TaxPayment`, `Penalty`, `TaxRefund`, `TaxClearance`
- **9 Custom Exceptions** in `com.auca.exceptions`

## OOP Concepts Demonstrated

- Encapsulation, Inheritance (2 levels), Polymorphism
- Interfaces, Abstract classes, Constructor chaining (`super(...)`)
- Runtime polymorphism via `TaxParty[]` and `Identifiable[]` arrays
- Exception handling with custom exceptions

## How to Build and Run

### Prerequisites
- Java JDK 8 or higher

### Compile (from project root)
```
mkdir out
javac -encoding UTF-8 -d out src\com\auca\exceptions\*.java
javac -encoding UTF-8 -cp out -d out src\com\auca\interfaces\*.java
javac -encoding UTF-8 -cp out -d out src\com\auca\abstracts\*.java
javac -encoding UTF-8 -cp out -d out src\com\auca\individualtaxpayer\*.java src\com\auca\corporatetaxpayer\*.java src\com\auca\revenueofficer\*.java src\com\auca\taxtype\*.java
javac -encoding UTF-8 -cp out -d out src\com\auca\taxobligation\*.java src\com\auca\taxdeclaration\*.java src\com\auca\taxassessment\*.java src\com\auca\taxpayment\*.java src\com\auca\penalty\*.java src\com\auca\taxrefund\*.java src\com\auca\taxclearance\*.java
javac -encoding UTF-8 -cp out -d out src\com\auca\main\Main.java
```

### Run
```
java -cp out com.auca.main.Main
```

### Or simply use the batch script (Windows)
```
run.bat
```

## Menu Options

| Option | Feature |
|--------|---------|
| 1 | Register Individual Taxpayer |
| 2 | Register Corporate Taxpayer |
| 3 | Register Revenue Officer |
| 4 | Register Tax Type |
| 5 | Create Tax Obligation |
| 6 | File Tax Declaration |
| 7 | Assess Declaration |
| 8 | Confirm Assessment |
| 9 | View All Records |
| 10 | View Declaration History |
| 11 | View Assessment History |
| 12 | Record Tax Payment |
| 13 | Calculate / Record Penalty |
| 14 | Request / Approve Refund |
| 15 | Request / Issue Tax Clearance |
| 16 | Search Record by ID / TIN |
| 17 | Update Eligible Record |
| 18 | View Taxpayer Statement |
| 19 | View Outstanding Balances |
| 20 | View Tax Reports |
| 21 | Demonstrate Polymorphism |
| 0 | Exit |

> **Note:** This is a teaching simulation. All rates, deadlines and thresholds are illustrative and must not be presented as official tax law.

## Package Structure

```
src/
└── com/auca/
    ├── interfaces/        (Identifiable, Validatable)
    ├── abstracts/         (TaxParty, RegisteredTaxpayer)
    ├── exceptions/        (9 custom exceptions)
    ├── individualtaxpayer/
    ├── corporatetaxpayer/
    ├── revenueofficer/
    ├── taxtype/
    ├── taxobligation/
    ├── taxdeclaration/
    ├── taxassessment/
    ├── taxpayment/
    ├── penalty/
    ├── taxrefund/
    ├── taxclearance/
    └── main/              (Main.java)
```
