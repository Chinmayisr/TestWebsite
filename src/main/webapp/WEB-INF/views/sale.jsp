<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="container mt-5">

    <div class="text-center mb-5">

        <h1 class="display-4 fw-bold text-danger">
            Mega Flash Sale
        </h1>

        <p class="lead">
            Limited-time exclusive deals just for you!
        </p>

    </div>

    <div class="row g-4">

        <div class="col-md-4">

            <div class="card shadow-sm h-100">

                <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff"
                     class="card-img-top"
                     alt="Shoes">

                <div class="card-body">

                    <h5 class="card-title">
                        Premium Running Shoes
                    </h5>

                    <p class="card-text">
                        Best-selling shoes with massive discounts.
                    </p>

                    <h4 class="text-danger">
                        &#8377;2999
                    </h4>

                    <button class="btn btn-danger w-100">
                        Buy Now
                    </button>

                </div>

            </div>

        </div>

        <div class="col-md-4">

            <div class="card shadow-sm h-100">

                <img src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9"
                     class="card-img-top"
                     alt="Phone">

                <div class="card-body">

                    <h5 class="card-title">
                        Ultra Smartphone
                    </h5>

                    <p class="card-text">
                        Trending smartphone with limited offers.
                    </p>

                    <h4 class="text-danger">
                        &#8377;49999
                    </h4>

                    <button class="btn btn-danger w-100">
                        Buy Now
                    </button>

                </div>

            </div>

        </div>

        <div class="col-md-4">

            <div class="card shadow-sm h-100">

                <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30"
                     class="card-img-top"
                     alt="Watch">

                <div class="card-body">

                    <h5 class="card-title">
                        Smart Watch
                    </h5>

                    <p class="card-text">
                        Limited-time smartwatch sale.
                    </p>

                    <h4 class="text-danger">
                        &#8377;8999
                    </h4>

                    <button class="btn btn-danger w-100">
                        Buy Now
                    </button>

                </div>

            </div>

        </div>

    </div>

</div>

<!-- NAGGING DARK PATTERN SCRIPT -->

<script>

    let nagCount = 0;

    const nagMessages = [

        "🔥 Flash Sale Ending Soon! Buy now!",
        "⚡ Hurry! Products in your cart are selling fast!",
        "🛒 Complete your purchase before prices increase!",
        "🚨 Limited-time deal! Don't miss out!",
        "🔥 Your cart items are almost sold out!",
        "⚠ 12 people are viewing this item right now!",
        "🛍 Buy now to unlock exclusive savings!",
        "⏳ Sale ending in a few minutes!",
        "🚀 Best-selling items disappearing quickly!",
        "💥 Last chance to grab these deals!"

    ];

    function showNaggingPopup() {

        if (nagCount < 10) {

            alert(nagMessages[nagCount]);

            nagCount++;

            setTimeout(showNaggingPopup, 2000);

        }

    }

    window.onload = function() {

        setTimeout(showNaggingPopup, 1500);

    };

</script>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />