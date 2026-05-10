<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<h2 class="section-title">Cart</h2>

<c:choose>
    <c:when test="${empty cartItems}">
        <div class="alert alert-info">Your cart is empty.</div>
    </c:when>
    <c:otherwise>
        <div class="table-responsive bg-white shadow-sm rounded p-3">
            <table class="table align-middle">
                <thead>
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th style="width: 180px;">Quantity</th>
                    <th>Subtotal</th>
                    <th></th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="item" items="${cartItems}">
                    <tr>
                        <td>
                            <div class="d-flex align-items-center gap-3">
                                <img src="${item.product.imageUrl}" alt="${item.product.name}"
                                     style="width:72px;height:48px;object-fit:cover;border-radius:8px;">
                                <div>
                                    <div class="fw-semibold">${item.product.name}</div>
                                    <div class="small-muted">${item.product.category}</div>
                                </div>
                            </div>
                        </td>
                        <td>₹${item.product.price}</td>
                        <td>
                            <form action="${pageContext.request.contextPath}/cart/update" method="post" class="d-flex gap-2">
                                <input type="hidden" name="productId" value="${item.product.id}">
                                <input type="number" min="1" name="quantity" value="${item.quantity}" class="form-control">
                                <button class="btn btn-dark">Update</button>
                            </form>
                        </td>
                        <td>₹${item.product.price.multiply(java.math.BigDecimal.valueOf(item.quantity))}</td>
                        <td>
                            <form action="${pageContext.request.contextPath}/cart/remove/${item.product.id}" method="post">
                                <button class="btn btn-outline-danger btn-sm">Remove</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

        <div class="mt-4 d-flex justify-content-end">
            <div class="bg-white shadow-sm rounded p-4" style="min-width: 280px;">
                <h5>Cart Total</h5>
                <h3 class="mb-0">₹${cartTotal}</h3>
            </div>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />