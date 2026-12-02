*** Settings ***
Library    DatabaseLibrary
Library    OperatingSystem
Suite Setup    Connect To Database    pymysql    db_name=${DBName}    db_user=${DBUser}    db_password=${DBPass}    db_host=${DBHost}    db_port=${DBPort}
Suite Teardown    Disconnect from database

*** Variables ***
${DBHost}       127.0.0.1
${DBName}       mydb
${DBUser}       root
${DBPass}       Pooja@2001
${DBPort}       3306

*** Test Cases ***
Create Table Person
    Execute Sql String    DROP TABLE IF EXISTS Person;
    ${output}=    Execute Sql String    CREATE TABLE Person(id INTEGER, First_name VARCHAR(20), Last_name VARCHAR(20));
    Log To Console    ${output}
    Should Be Equal As Strings    ${output}    None

Inserting Data in Person Table
    #Single record
    ${output}=  execute sql string    Insert into Person values(101,"John","Canody")

    #Multiple Records
    ${output}=  execute sql script    ./Testdata/mydb_person_insertdata.sql
    log to console    ${output}
    should be equal as strings    ${output}     None

Check David record present in person table
    check if exists in database    Select id from Person where first_name="john";
Check if record not present in the table
    check if not exists in database    Select id from Person where first_name="abc";

check table exists in mydb database
    table must exist    Person
Verify row count is zero
    row count is 0    Select * from Person where First_name="xyz";
Verify row count is equal to some value
    row count is equal to x    Select * from Person where First_name="John"     1
Verify row count is greater than some value
    row count is greater than x    Select * from Person where First_name="John"     0

Verify row count is less than some value
    row count is less than x        Select * from Person where First_name="John"     5

Update record in person table
    ${output}=  execute sql string    update Person set first_name="TXZ" where Id=2;
    log to console    ${output}
    should be equal as strings    ${output}     None

Retrieve records from person table
    @{query results}=   query    Select * from Person;
       Log To Console    ${query results}
delete records from person table
    ${output}=  execute sql string    Delete from person where id=2;
    log to console    ${output}
    should be equal as strings    ${output}     None