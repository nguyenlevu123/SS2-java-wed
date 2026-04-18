- Vì sao error dùng Request Scope?
Request chỉ tồn tại 1 lần gửi → hiển thị lỗi 1 lần
Nếu dùng Session:
lỗi sẽ “ám” mãi
user reload vẫn thấy lỗi → UX tệ

-> Request giống như tờ giấy note, đọc xong là bỏ.

- Vì sao totalViewCount dùng Application Scope?
Application dùng chung toàn hệ thống
Nếu dùng Session:
mỗi user có 1 biến riêng
A thấy 3, B thấy 1 → sai logic

-> Application giống bảng LED treo giữa công ty.

- Race Condition là gì?

Là khi nhiều thread cùng sửa 1 biến → kết quả sai.

Code lỗi:
Integer count = (Integer) application.getAttribute("totalViewCount");
count++;
application.setAttribute("totalViewCount", count);
Vấn đề:
2 user cùng đọc count = 5
cả 2 cùng +1 → đều thành 6
đúng phải là 7 
 Cách fix:
synchronized (application) {
Integer count = (Integer) application.getAttribute("totalViewCount");
if (count == null) count = 0;
count++;
application.setAttribute("totalViewCount", count);
}

-> đảm bảo chỉ 1 thread được vào “khu vực tăng biến” tại 1 thời điểm