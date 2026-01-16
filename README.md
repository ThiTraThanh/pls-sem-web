Mục đích xây dựng pls-sem-web:
1. Dễ dàng tiếp cận với người mới bắt đầu làm nghiên cứu định lượng
2. Dễ dàng thao tác và thực hiện các bước thực hiện đánh giá mô hình PLS-SEM
3. Tích hợp các kiến thức cơ bản về PLS-SEM và các nguồn kiến thức uy tín để dễ dàng tìm hiểu khi mới bắt đầu

Tính năng:
1. Chạy PLS-SEM
2. Chạy bootstrapping với 10 000 mẫu lặp lại

Hướng dẫn sử dụng:
1. Tải file dữ liệu sạch (.xlsx hoặc .csv)
- Các tên biến quan sát đã được chuẩn hoá (ví dụ: INF1, INF2,...)
- Đã xử lý missing value
- Ngoài hàng đầu tiên, các hàng còn lại là số nguyên dương
2. Hệ thống sẽ tổng hợp các biến quan sát thành các biến tiềm ẩn
Bạn cần:
- Điều chỉnh loại mô hình đo lường (mặc định là mô hình reflective), nếu muốn đổi thì làm theo hướng dẫn.
- Nối các đường dẫn quan hệ
3. Chạy mô hình:
2.1. Chọn "all"
- Hệ thống sẽ chạy kết quả toàn bộ từ A-Z bao gồm cả bootstapping
- Tải file xuống để xem chi tiết
2.2. Chọn "part"
Đánh giá mô hình PLS-SEM bao gồm:
- Mô hình đo lường
- Mô hình cấu trúc
Chương trình sẽ tự đầu tính toán và đưa ra các output theo thứ tự:
1. Đánh giá mô hình đo lường:
Outer loading -> Cronbach's alpha/rho_A/rho_C -> AVE -> HTMT
Với mỗi bước chạy, chương trình sẽ hiển thị các kết quả không đạt chuẩn và đưa ra các gợi ý về điều chỉnh mô hình cho phù hợp.
- Bấm vào chi tiết lý giải để hiểu thêm về kiến thức
2. Đánh giá mô hình cấu trúc:
VIF -(chạy bootstrapping)-> Path coefficient (total indirect and direct) | p-values -> R-square (Mức độ giải thích của biến độc lập cho phụ thuộc) -> fSquare (mức độ ảnh hưởng của biến độc lập lên biến phụ thuộc là mạnh hay yếu)
