<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="hero mb-4">
    <h1 class="display-6 fw-bold">Welcome to Ecommerce</h1>
    <p class="lead mb-4">A clean store template with home, products, wishlist, and cart pages.</p>
    <a href="${pageContext.request.contextPath}/products" class="btn btn-light btn-lg">Browse Products</a>
</div>

<h3 class="section-title">Featured Products</h3>
<div class="row g-4">
    <c:forEach var="p" items="${featuredProducts}">
        <div class="col-md-4">
            <div class="card h-100 shadow-sm">
                <img src="${p.imageUrl}" class="card-img-top" alt="${p.name}">
                <div class="card-body">
                    <h5 class="card-title">${p.name}</h5>
                    <p class="small-muted">${p.category}</p>
                    <p class="card-text">${p.description}</p>
                    <div class="d-flex justify-content-between align-items-center">
                        <strong>₹${p.price}</strong>
                        <form action="${pageContext.request.contextPath}/cart/add/${p.id}" method="post">
                            <button class="btn btn-primary btn-sm">Add to Cart</button>
                        </form>
                    </div>
                    <form action="${pageContext.request.contextPath}/wishlist/add/${p.id}" method="post" class="mt-2">
                        <button class="btn btn-outline-danger btn-sm w-100">Add to Wishlist</button>
                    </form>
                </div>
            </div>
        </div>
    </c:forEach>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />