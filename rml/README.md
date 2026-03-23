## Tổng quan

Thư mục này chứa tool RMLMapper để thực hành mapping bằng RML cho các nguồn dữ liệu không phải Relational Database (hiện tại là CSV và JSON).

## Chức năng các thành phần

| Thành phần | Vai trò thực tế |
| :--- | :--- |
| rmlmapper.jar | Công cụ chạy RML phiên bản 8.1.0. |
| mapping_csv.rml.ttl | Định nghĩa quy tắc ánh xạ RML cho file CSV (users.csv, posts.csv, comments.csv). |
| mapping_json.rml.ttl | Định nghĩa quy tắc ánh xạ RML cho file JSON (dataset.json). |
| run.bat | Script tiện ích để tự động chạy RMLMapper cho cả CSV và JSON. |

## Quy trình thực hiện

1. Đảm bảo đã thiết lập xong thư mục và cài đặt Java.
2. Tải bản RMLMapper 8.1.0 từ [GitHub Releases](https://github.com/RMLio/rmlmapper-java/releases/tag/v8.1.0), đổi tên file đã tải thành `rmlmapper.jar` và thả vào thư mục này.
3. Chạy file `run.bat` (Hoặc mở terminal ở thư mục này và chạy các dòng lệnh java -jar tương ứng trong file run.bat).
4. Kết quả RDF sẽ được xuất ra dưới dạng file `output_csv.ttl` và `output_json.ttl` trực tiếp trong thư mục này.
5. Bạn có thể import 2 file này vào Protégé để vẽ Ontology Graph và thực hành SPARQL.
