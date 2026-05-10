<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="container mt-5">

    <h1 class="mb-4 text-danger fw-bold">
        Checkout
    </h1>

    <div class="row">

        <!-- CART ITEMS -->

        <div class="col-md-8">

            <div class="card shadow-sm">

                <div class="card-body">

                    <h3 class="mb-4">
                        Order Summary
                    </h3>

                    <c:forEach var="item" items="${cartItems}">

                        <div class="checkout-item d-flex justify-content-between align-items-center mb-4">

                            <div class="d-flex align-items-center gap-3">

                                <img src="${item.product.imageUrl}"
                                     class="checkout-img"
                                     alt="${item.product.name}">

                                <div>

                                    <h5 class="mb-1">
                                        ${item.product.name}
                                    </h5>

                                    <small class="text-muted">
                                        Qty: ${item.quantity}
                                    </small>

                                </div>

                            </div>

                            <div>

                                <strong>
                                    &#8377;${item.product.price * item.quantity}
                                </strong>

                            </div>

                        </div>

                    </c:forEach>

                </div>

            </div>

        </div>

        <!-- DRIP PRICING SECTION -->

        <div class="col-md-4">

            <div class="card shadow-lg border-danger">

                <div class="card-body">

                    <h3 class="mb-4 text-danger">
                        Payment Details
                    </h3>

                    <div class="price-row">

                        <span>Cart Total</span>

                        <span>
                            &#8377;${cartTotal}
                        </span>

                    </div>

                    <div class="price-row">

                        <span>Platform Fee</span>

                        <span>
                            &#8377;49
                        </span>

                    </div>

                    <div class="price-row">

                        <span>Convenience Fee</span>

                        <span>
                            &#8377;99
                        </span>

                    </div>

                    <div class="price-row">

                        <span>Packaging Charges</span>

                        <span>
                            &#8377;39
                        </span>

                    </div>

                    <div class="price-row">

                        <span>Delivery Protection</span>

                        <span>
                            &#8377;59
                        </span>

                    </div>

                    <div class="price-row">

                        <span>GST (18%)</span>

                        <span>
                            &#8377;299
                        </span>

                    </div>

                    <hr>

                    <!-- FINAL MANIPULATED PRICE -->

                    <div class="d-flex justify-content-between align-items-center">

                        <h4 class="text-danger fw-bold">
                            Final Total
                        </h4>

                        <h4 class="text-danger fw-bold">

                            &#8377;${cartTotal + 545}

                        </h4>

                    </div>

                    <!-- DARK PATTERN WARNING STYLE -->

                    <div class="drip-warning mt-4">

                        Prices updated due to taxes,
                        protection and platform fees.

                    </div>

                    <button class="btn btn-danger btn-lg w-100 mt-4">

                        Proceed To Payment

                    </button>

                </div>

            </div>

        </div>

    </div>

</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />