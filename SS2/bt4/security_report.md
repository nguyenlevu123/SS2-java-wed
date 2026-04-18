- XSS là gì?

XSS (Cross-Site Scripting) là lỗ hổng cho phép attacker chèn JavaScript vào web, khiến code chạy trên trình duyệt người dùng.

Ví dụ input:

<script>alert('xss')</script>
 Vì sao <c:out> an toàn hơn ${}?
 ${keyword} (nguy hiểm)
<script>alert(1)</script>
 -> browser hiểu là JS → chạy

còn c:out -> <c:out value="${keyword}" />
 sẽ escape thành:
&lt;script&gt;alert(1)&lt;/script&gt;
 browser chỉ hiển thị text → KHÔNG chạy

- <c:if> vs <c:choose>
                c:if	        c:choose
kiểu	        if đơn	        if-else
dùng khi	    điều kiện đơn	nhiều nhánh

 Trong bài:

Giá vé → nhiều trường hợp → dùng c:choose
Vé còn lại → nhiều trạng thái → dùng c:choose
- <c:url> vs hardcode
<c:url value="/events/1/book"/>
 nếu deploy:
/ticketing/events/1/book
 tự thêm context path

hardcode:
href="/events/1/book"
 sẽ sai khi deploy