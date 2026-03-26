@echo off
cd /d "%~dp0"
echo Running RMLMapper for CSV dataset...
java -jar rmlmapper.jar -m mapping_csv.rml.ttl -o output_csv.ttl -s turtle
echo Done running CSV mapping. output_csv.ttl created.

echo.
echo Running RMLMapper for JSON dataset...
java -jar rmlmapper.jar -m mapping_json.rml.ttl -o output_json.ttl -s turtle
echo Done running JSON mapping. output_json.ttl created.

echo.
echo Running RMLMapper for SQL dataset...
echo (Note: Ensure you have a DB instance running and the required JDBC driver in the RMLMapper's classpath)
java -jar rmlmapper.jar -m mapping_sql.rml.ttl -o output_sql.ttl -s turtle
echo Done running SQL mapping. output_sql.ttl might be empty if DB connection fails.
pause
