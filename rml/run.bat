@echo off
cd /d "%~dp0"
echo Running RMLMapper for CSV dataset...
java -jar rmlmapper.jar -m mapping_csv.rml.ttl -o output_csv.ttl -s turtle
echo Done running CSV mapping. output_csv.ttl created.

echo.
echo Running RMLMapper for JSON dataset...
java -jar rmlmapper.jar -m mapping_json.rml.ttl -o output_json.ttl -s turtle
echo Done running JSON mapping. output_json.ttl created.
pause
