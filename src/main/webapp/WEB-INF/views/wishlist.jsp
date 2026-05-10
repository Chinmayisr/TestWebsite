<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<h2 class="section-title">Wishlist</h2>

<c:choose>
    <c:when test="${empty wishlistItems}">
        <div class="alert alert-info">Your wishlist is empty.</div>
    </c:when>
    <c:otherwise>
        <div class="row g-4">
            <c:forEach var="item" items="${wishlistItems}">
                <div class="col-md-4">
                    <div class="card h-100 shadow-sm">
                        <img src="${item.product.imageUrl}" class="card-img-top" alt="${item.product.name}">
                        <div class="card-body">
                            <h5 class="card-title">${item.product.name}</h5>
                            <p class="small-muted">${item.product.category}</p>
                            <p>${item.product.description}</p>
                            <strong>₹${item.product.price}</strong>

                            <div class="mt-3 d-flex gap-2">
                                <form action="${pageContext.request.contextPath}/cart/add/${item.product.id}" method="post" class="flex-fill">
                                    <button class="btn btn-primary w-100">Add to Cart</button>
                                </form>
                                <form action="${pageContext.request.contextPath}/wishlist/remove/${item.product.id}" method="post" class="flex-fill">
                                    <button class="btn btn-outline-danger w-100">Remove</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />