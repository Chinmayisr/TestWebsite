<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<h2 class="section-title">Products</h2>

<form class="row g-2 mb-4"
      action="${pageContext.request.contextPath}/products"
      method="get">

    <div class="col-md-10">
        <input type="text"
               name="q"
               value="${q}"
               class="form-control"
               placeholder="Search by name, category, or description">
    </div>

    <div class="col-md-2">
        <button class="btn btn-dark w-100">
            Search
        </button>
    </div>

</form>

<div class="row g-4">

    <c:forEach var="p" items="${products}">

        <div class="col-md-4">

            <div class="card h-100 shadow-sm">

                <img src="${p.imageUrl}"
                     class="card-img-top"
                     alt="${p.name}">

                <div class="card-body d-flex flex-column">

                    <h5 class="card-title">
                        ${p.name}
                    </h5>

                    <p class="small-muted">
                        ${p.category}
                    </p>

                    <p class="card-text flex-grow-1">
                        ${p.description}
                    </p>

                    <strong class="mb-2">
                        ₹${p.price}
                    </strong>


                    <div class="d-flex gap-2">

                        <form action="${pageContext.request.contextPath}/cart/add/${p.id}"
                              method="post"
                              class="flex-fill">

                            <button class="btn btn-primary w-100">
                                Add to Cart
                            </button>

                        </form>

                        <form action="${pageContext.request.contextPath}/wishlist/add/${p.id}"
                              method="post"
                              class="flex-fill">

                            <button class="btn btn-outline-danger w-100">
                                Wishlist
                            </button>

                        </form>

                    </div>

                </div>

            </div>

        </div>

    </c:forEach>

</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />