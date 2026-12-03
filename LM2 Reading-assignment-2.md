Task 1
Create a CSV file containing at least three records that use the following heading structure: 

Name
Pet Name
Pet Type

#------------------------------------------------------------
# Name: Kimberly Smith
# Course: PowerShell Intermediate
# Instructor: Rachel Gehrke
# Assignment: Create a CSV File
# Date: 11/05/2026
# Description:
# Creates a CSV file containing pet information and exports
# the data to Pets.csv.
#------------------------------------------------------------

$data = @(
    [PSCustomObject]@{
        Name     = "Kimberly Smith"
        "Pet Name" = "Oscar"
        "Pet Type" = "Cat"
    }
    [PSCustomObject]@{
        Name     = "John Doe"
        "Pet Name" = "Buddy"
        "Pet Type" = "Dog"
    }
    [PSCustomObject]@{
        Name     = "Jane Miller"
        "Pet Name" = "Goldie"
        "Pet Type" = "Fish"
    }
)

$data | Export-Csv -Path ".\Pets.csv" -NoTypeInformation

Write-Host "CSV file created successfully!"


Task 2
Import the CSV file using PowerShell. 

#------------------------------------------------------------
# Name: Kimberly Smith
# Course: PowerShell Intermediate
# Instructor: Rachel Gehrke
# Assignment: Task 2 - Import CSV File
# Date: 11/05/2026
# Description:
# Imports the Pets.csv file and displays the
# contents in PowerShell.
#------------------------------------------------------------

# Import the CSV file

$pets = Import-Csv .\Pets.csv

# Display the imported data

$pets


Task 3
Convert and export the objects as JSON. 

#------------------------------------------------------------
# Name: Kimberly Smith
# Course: PowerShell Intermediate
# Instructor: Rachel Gehrke
# Assignment: Task 3 - Convert and Export Objects as JSON
# Date: 11/05/2026
# Description:
# Imports data from the Pets.csv file, converts the
# objects to JSON format, and exports the data to
# a file named Pets.json.
#------------------------------------------------------------

# Import the CSV file

$pets = Import-Csv .\Pets.csv

# Convert the data to JSON

$pets | ConvertTo-Json | Out-File .\Pets.json

Write-Host "JSON file created successfully."

# LM2 Reading Assignment
## Reading Completed
Chapter 11 - The Pipeline, Deeper
Chapter 12 - Working with Data

# LM2

# **Key Takeaways**

1. The PowerShell pipeline passes objects between commands, making it easier to filter, sort, and manipulate data.
2. Structured data formats such as CSV and JSON allow administrators to organize and exchange information efficiently.
3. Import-Csv, Export-Csv, and ConvertTo-Json are powerful commands that simplify data management and automation tasks.

# **Structured Data Practice**

### CSV File

File Name: Pets.csv

Number of Records: 3

# **Imported Data**

Number of Objects Imported: 3

Property Name:

- Name
- Pet Name
- Pet Type

# **JSON Conversion**

Observation:

The CSV data was successfully converted into JSON format. JSON provides a structured and readable way to store and transfer data between systems and applications.

# **Reflection**

**The most useful thing I learned from this reading was:**

How PowerShell can work with structured data using CSV and JSON files to automate data management tasks.

**One way structured data can help administrators automate tasks is:**

Administrators can import, modify, and export large amounts of data, such as user accounts, device inventories, or reports, without manually updating each record.

**The question I still have is:**

How can PowerShell use JSON data with web APIs to automate tasks across cloud services and applications?
