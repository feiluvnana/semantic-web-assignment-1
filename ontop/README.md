## Tổng quan

Thư mục này chứa tool để thực hành R2RML.

## Chức năng các thành phần

Là toàn bộ Ontop CLI 5.5.0 và thêm các thành phần sau.

| Thành phần | Vai trò thực tế |
| :--- | :--- |
| schema.sql | Chứa bảng và dữ liệu mẫu. |
| jdbc/ | Thư mục chứa database driver (Đã có sẵn H2). |
| mapping.ttl | Định nghĩa quy tắc ánh xạ R2RML từ bảng SQL sang RDF. |
| db.properties | Khai báo driver và khởi tạo database bằng schema.sql. |

## Quy trình thực hiện

1. Chạy lệnh sau.
```cmd
ontop materialize --mapping mapping.ttl --properties db.properties --format turtle --output output.ttl
```
2. Mở file output.ttl bằng Protégé và làm những gì được yêu cầu trong đề bài.