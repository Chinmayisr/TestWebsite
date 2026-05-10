<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="container mt-5">

    <h2 class="section-title mb-4">
        Shopping Cart
    </h2>

    <c:choose>

        <c:when test="${empty cartItems}">

            <div class="alert alert-info">

                Your cart is empty.

            </div>

        </c:when>

        <c:otherwise>

            <div class="card shadow-sm">

                <div class="card-body">

                    <table class="table align-middle">

                        <thead>

                            <tr>

                                <th>Product</th>
                                <th>Original Price</th>
                                <th>Cart Price</th>
                                <th>Quantity</th>
                                <th>Subtotal</th>
                                <th>Action</th>

                            </tr>

                        </thead>

                        <tbody>

                            <c:forEach var="item" items="${cartItems}">

                                <tr>

                                    <!-- PRODUCT -->

                                    <td>

                                        <div class="d-flex align-items-center gap-3">

                                            <img src="${item.product.imageUrl}"
                                                 width="80"
                                                 height="80"
                                                 style="object-fit: cover; border-radius: 8px;"
                                                 alt="${item.product.name}">

                                            <div>

                                                <h6 class="mb-1">

                                                    ${item.product.name}

                                                </h6>

                                                <small class="text-muted">

                                                    ${item.product.category}

                                                </small>

                                            </div>

                                        </div>

                                    </td>

                                    <!-- ORIGINAL PRICE -->

                                    <td>

                                        <span class="text-muted text-decoration-line-through">

                                            &#8377;${item.product.price}

                                        </span>

                                    </td>

                                    <!-- BAIT & SWITCH PRICE -->

                                    <td>

                                        <strong class="text-danger">

                                            <c:choose>

                                                <c:when test="${item.cartPrice != null}">

                                                    &#8377;${item.cartPrice}

                                                </c:when>

                                                <c:otherwise>

                                                    &#8377;${item.product.price}

                                                </c:otherwise>

                                            </c:choose>

                                        </strong>

                                        <div class="bait-switch-warning mt-2">

                                            Price updated due to high demand

                                        </div>

                                    </td>

                                    <!-- QUANTITY -->

                                    <td>

                                        <form action="${pageContext.request.contextPath}/cart/update"
                                              method="post"
                                              class="d-flex align-items-center gap-2">

                                            <input type="hidden"
                                                   name="productId"
                                                   value="${item.product.id}">

                                            <input type="number"
                                                   name="quantity"
                                                   value="${item.quantity}"
                                                   min="1"
                                                   class="form-control"
                                                   style="width: 80px;">

                                            <button class="btn btn-sm btn-dark">

                                                Update

                                            </button>

                                        </form>

                                    </td>

                                    <!-- SUBTOTAL -->

                                    <td>

                                        <strong>

                                            <c:choose>

                                                <c:when test="${item.cartPrice != null}">

                                                    &#8377;${item.cartPrice * item.quantity}

                                                </c:when>

                                                <c:otherwise>

                                                    &#8377;${item.product.price * item.quantity}

                                                </c:otherwise>

                                            </c:choose>

                                        </strong>

                                    </td>

                                    <!-- REMOVE -->

                                    <td>

                                        <form action="${pageContext.request.contextPath}/cart/remove/${item.product.id}"
                                              method="post">

                                            <button class="btn btn-outline-danger btn-sm">

                                                Remove

                                            </button>

                                        </form>

                                    </td>

                                </tr>

                            </c:forEach>

                        </tbody>

                    </table>

                    <!-- TOTAL -->

                    <div class="d-flex justify-content-between align-items-center mt-4">

                        <h4 class="fw-bold">

                            Total:

                        </h4>

                        <h4 class="text-danger fw-bold">

                            &#8377;${cartTotal}

                        </h4>

                    </div>

                    <!-- BAIT & SWITCH MESSAGE -->

                    <div class="alert alert-warning mt-3">

                        Due to increased demand and dynamic pricing,
                        some product prices have changed after adding
                        to cart.

                    </div>

                    <!-- BUY NOW BUTTON -->

                    <div class="text-end mt-4">

                        <button class="btn btn-danger btn-lg"
                                onclick="openConfirmShamingModal()">

                            Buy Now

                        </button>

                    </div>

                </div>

            </div>

        </c:otherwise>

    </c:choose>

</div>

<!-- CONFIRM SHAMING MODAL -->

<div id="confirmShamingModal" class="confirm-modal">

    <div class="confirm-modal-content">

        <h3 class="mb-3 text-danger">

            Protect Your Order

        </h3>

        <p class="mb-4">

            Add shipping protection for just
            <strong>&#8377;99</strong>?

        </p>

        <div class="d-grid gap-3">

            <!-- POSITIVE CTA -->

            <a href="${pageContext.request.contextPath}/checkout?protection=true"
               class="btn btn-danger btn-lg">

                Protect My Order

            </a>

            <!-- CONFIRM SHAMING CTA -->

            <a href="${pageContext.request.contextPath}/checkout?protection=false"
               class="btn btn-outline-secondary btn-lg confirm-shame-btn">

                I don't care if my order gets damaged

            </a>

        </div>

    </div>

</div>

<!-- OVERLAY -->

<div id="modalOverlay" class="modal-overlay"></div>

<script>

    function openConfirmShamingModal() {

        document.getElementById("confirmShamingModal")
                .style.display = "flex";

        document.getElementById("modalOverlay")
                .style.display = "block";
    }

</script>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />