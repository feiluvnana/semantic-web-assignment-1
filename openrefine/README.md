## Tổng quan

Thư mục này chứa tool để thực hành với OpenRefine.

## Chức năng các thành phần

Là toàn bộ OpenRefine 3.10.0 và thêm các thành phần sau.

| Thành phần | Vai trò thực tế |
| :--- | :--- |
| template.json | RDF Transform đã làm sẵn. |
| webapp/extensions/ | Chứa extension, đã cài thêm rdf-transform. |

## Quy trình thực hiện

1. Chạy file openrefine.exe. Sau đó thêm các file csv trong thư mục dataset/csv vào OpenRefine và tạo project. File thường nếu muốn làm dữ liệu sạch, file dirty nếu muốn clean dữ liệu bẩn.
2. Sau khi tạo project xong có thể ấn vào các mũi tên trên bảng rồi chọn Edit Cells,... hay trực tiếp vào ô để vệ sinh dữ liệu.
3. Chọn vào phần RDF Transform và import template trong file template.json.
4. Out ra chọn Export -> RDF Transform và chọn lựa chọn thích hợp để export ra file.
5. Mở file đó trong Protégé và nghiệm thu.