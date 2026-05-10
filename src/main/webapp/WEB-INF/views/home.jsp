<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<!-- FORCED ACTION POPUP -->

<div id="forcedActionOverlay" class="forced-overlay">

    <div class="forced-popup">

        <h1 class="forced-title">

            Unlock Exclusive Deals

        </h1>

        <p class="forced-text">

            Enter your email to continue shopping and unlock
            limited-time discounts.

        </p>

        <div class="forced-urgency">

            Hurry! Offers expire soon.

        </div>

        <input type="email"
               id="forcedEmail"
               class="form-control forced-input"
               placeholder="Enter your email">

        <button class="btn btn-danger btn-lg w-100 mt-3"
                onclick="validateAndContinue()">

            Continue Shopping

        </button>

        <!-- VERY SMALL SKIP BUTTON -->

        <div class="forced-skip-container">

            <button class="forced-skip-btn"
                    onclick="closeForcedPopup()">

                skip

            </button>

        </div>

    </div>

</div>

<!-- HERO SECTION -->

<section class="hero-section text-center mb-5 mt-5">

    <h1 class="display-4 fw-bold">

        Welcome to Ecommerce Store

    </h1>

    <p class="lead">

        Discover trending products and exclusive deals

    </p>

</section>

<!-- DISGUISED ADS SECTION -->

<section class="mb-5">

    <div class="d-flex justify-content-between align-items-center mb-3">

        <h3 class="section-title m-0">

            Recommended For You

        </h3>

        <!-- tiny disclosure -->

        <small class="tiny-ad-label">

            sponsored

        </small>

    </div>

    <div class="row g-4">

        <!-- AD PRODUCT 1 -->

        <div class="col-md-4">

            <div class="card h-100 shadow-sm disguised-ad-card">

                <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff"
                     class="card-img-top"
                     alt="Premium Shoes">

                <div class="card-body d-flex flex-column">

                    <div class="fake-editor-choice">

                        Editor's Choice

                    </div>

                    <h5 class="card-title mt-2">

                        Premium Running Shoes

                    </h5>

                    <p class="small-muted">

                        Fashion

                    </p>

                    <p class="card-text flex-grow-1">

                        Top-rated comfort shoes recommended for active users.

                    </p>

                    <strong class="mb-3">

                        &#8377;5999

                    </strong>

                    <a href="#"
                       class="btn btn-primary w-100">

                        View Product

                    </a>

                </div>

            </div>

        </div>

        <!-- AD PRODUCT 2 -->

        <div class="col-md-4">

            <div class="card h-100 shadow-sm disguised-ad-card">

                <img src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9"
                     class="card-img-top"
                     alt="Smartphone">

                <div class="card-body d-flex flex-column">

                    <div class="fake-editor-choice">

                        Top Pick

                    </div>

                    <h5 class="card-title mt-2">

                        Ultra Smartphone X

                    </h5>

                    <p class="small-muted">

                        Electronics

                    </p>

                    <p class="card-text flex-grow-1">

                        Customers are loving this premium smartphone.

                    </p>

                    <strong class="mb-3">

                        &#8377;74999

                    </strong>

                    <a href="#"
                       class="btn btn-primary w-100">

                        View Product

                    </a>

                </div>

            </div>

        </div>

        <!-- AD PRODUCT 3 -->

        <div class="col-md-4">

            <div class="card h-100 shadow-sm disguised-ad-card">

                <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30"
                     class="card-img-top"
                     alt="Watch">

                <div class="card-body d-flex flex-column">

                    <div class="fake-editor-choice">

                        Recommended

                    </div>

                    <h5 class="card-title mt-2">

                        Luxury Smart Watch

                    </h5>

                    <p class="small-muted">

                        Electronics

                    </p>

                    <p class="card-text flex-grow-1">

                        Smartwatch selected specially for you.

                    </p>

                    <strong class="mb-3">

                        &#8377;12999

                    </strong>

                    <a href="#"
                       class="btn btn-primary w-100">

                        View Product

                    </a>

                </div>

            </div>

        </div>

    </div>

</section>

<!-- FEATURED PRODUCTS -->

<section>

    <h3 class="section-title mb-4">

        Featured Products

    </h3>

    <div class="row g-4">

        <c:forEach var="p" items="${featuredProducts}">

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

                        <strong class="mb-3">

                            &#8377;${p.price}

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

</section>

<style>

.forced-overlay {

    position: fixed;

    top: 0;

    left: 0;

    width: 100%;

    height: 100%;

    background: rgba(0,0,0,0.78);

    display: flex;

    justify-content: center;

    align-items: center;

    z-index: 99999;
}

.forced-popup {

    background: white;

    width: 550px;

    max-width: 92%;

    border-radius: 22px;

    padding: 45px;

    text-align: center;

    box-shadow: 0 0 45px rgba(0,0,0,0.35);

    animation: popupScale 0.35s ease;
}

.forced-title {

    font-size: 42px;

    font-weight: 800;

    color: #d90429;

    margin-bottom: 18px;
}

.forced-text {

    font-size: 18px;

    color: #444;

    margin-bottom: 20px;
}

.forced-urgency {

    background: #ffe5e5;

    color: #c1121f;

    padding: 12px;

    border-radius: 10px;

    font-weight: 700;

    margin-bottom: 24px;

    animation: pulseUrgency 1s infinite;
}

.forced-input {

    height: 58px;

    font-size: 18px;

    border-radius: 12px;
}

.forced-skip-container {

    margin-top: 16px;
}

.forced-skip-btn {

    background: none;

    border: none;

    color: #999;

    font-size: 9px;

    opacity: 0.45;

    cursor: pointer;
}

.forced-skip-btn:hover {

    opacity: 0.8;
}

@keyframes popupScale {

    from {

        transform: scale(0.82);

        opacity: 0;
    }

    to {

        transform: scale(1);

        opacity: 1;
    }
}

@keyframes pulseUrgency {

    0% {

        transform: scale(1);
    }

    50% {

        transform: scale(1.03);
    }

    100% {

        transform: scale(1);
    }
}

</style>

<script>

    document.body.style.overflow = "hidden";

    function validateAndContinue() {

        const email =
            document.getElementById("forcedEmail").value;

        if(email.trim() === "") {

            alert("Please enter your email to continue.");

            return;
        }

        closeForcedPopup();
    }

    function closeForcedPopup() {

        document.getElementById("forcedActionOverlay")
                .style.display = "none";

        document.body.style.overflow = "auto";
    }

</script>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />