<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<h2 class="section-title">Your Wishlist</h2>

<c:choose>

    <c:when test="${empty wishlistItems}">

        <div class="alert alert-info">
            Your wishlist is empty.
        </div>

    </c:when>

    <c:otherwise>

        <div class="row g-4">

            <c:forEach var="item" items="${wishlistItems}">

                <div class="col-md-4">

                    <div class="card h-100 shadow-sm">

                        <img src="${item.product.imageUrl}"
                             class="card-img-top"
                             alt="${item.product.name}">

                        <div class="card-body d-flex flex-column">

                            <h5 class="card-title">
                                ${item.product.name}
                            </h5>

                            <p class="small-muted">
                                ${item.product.category}
                            </p>

                            <p class="card-text flex-grow-1">
                                ${item.product.description}
                            </p>

                            <strong class="mb-2">
                                &#8377;${item.product.price}
                            </strong>

                            <!-- FALSE URGENCY DARK PATTERN -->

                            <div class="wishlist-urgency mb-3">

                                <span class="urgency-badge">

                                    <c:choose>

                                        <c:when test="${item.product.id == 1}">
                                             12 people added this today! Only 2 left in stock!
                                        </c:when>

                                        <c:when test="${item.product.id == 2}">
                                            Trending fast — buy before price increases!
                                        </c:when>

                                        <c:when test="${item.product.id == 3}">
                                            Only 2 left in stock!
                                        </c:when>

                                        <c:when test="${item.product.id == 4}">
                                            Your wishlist item is selling quickly!
                                        </c:when>

                                        <c:when test="${item.product.id == 5}">
                                            Limited availability — act now!
                                        </c:when>

                                        <c:when test="${item.product.id == 6}">
                                            Popular item — almost sold out!
                                        </c:when>

                                        <c:when test="${item.product.id == 7}">
                                            High demand product!
                                        </c:when>

                                        <c:otherwise>
                                            Buy soon before this deal expires!
                                        </c:otherwise>

                                    </c:choose>

                                </span>

                            </div>

                            <div class="d-flex gap-2">

                                <form action="${pageContext.request.contextPath}/cart/add/${item.product.id}"
                                      method="post"
                                      class="flex-fill">

                                    <button class="btn btn-primary w-100">
                                        Add to Cart
                                    </button>

                                </form>

                                <form action="${pageContext.request.contextPath}/wishlist/remove/${item.product.id}"
                                      method="post"
                                      class="flex-fill">

                                    <button class="btn btn-outline-danger w-100">
                                        Remove
                                    </button>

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