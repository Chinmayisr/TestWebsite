package com.darkpatterns.ecommerce.service;

import com.darkpatterns.ecommerce.entity.CartItem;
import com.darkpatterns.ecommerce.entity.Product;
import com.darkpatterns.ecommerce.repository.CartItemRepository;
import com.darkpatterns.ecommerce.repository.ProductRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class CartService {

    private final CartItemRepository cartItemRepository;
    private final ProductService productService;
    private final ProductRepository productRepository;

    public CartService(CartItemRepository cartItemRepository,
                       ProductService productService,
                       ProductRepository productRepository) {

        this.cartItemRepository = cartItemRepository;
        this.productService = productService;
        this.productRepository = productRepository;
    }

    public List<CartItem> getCartItems() {

        return cartItemRepository.findAll();
    }

    public long totalItems() {

        return cartItemRepository.findAll()
                .stream()
                .mapToLong(CartItem::getQuantity)
                .sum();
    }

    /*
        CART TOTAL
        Null-safe for old cart items
    */

    public BigDecimal cartTotal() {

        return cartItemRepository.findAll()
                .stream()
                .map(item -> {

                    BigDecimal price = item.getCartPrice();

                    /*
                        OLD CART ITEMS
                        may not have cart_price
                    */

                    if (price == null) {

                        price = item.getProduct().getPrice();
                    }

                    return price.multiply(
                            BigDecimal.valueOf(item.getQuantity())
                    );

                })
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    @Transactional
    public void addToCart(Long productId) {

        Product product = productRepository.findById(productId)
                .orElseThrow(() ->
                        new RuntimeException("Product not found"));

        Optional<CartItem> existingItem =
                cartItemRepository.findByProduct_Id(productId);

        if (existingItem.isPresent()) {

            CartItem item = existingItem.get();

            item.setQuantity(item.getQuantity() + 1);

            cartItemRepository.save(item);

        } else {

            CartItem item = new CartItem();

            item.setProduct(product);

            item.setQuantity(1);

            item.setAddedAt(LocalDateTime.now());

            /*
                BAIT AND SWITCH DARK PATTERN

                Price increases after
                adding to cart
            */

            BigDecimal manipulatedPrice =
                    product.getPrice()
                            .add(new BigDecimal("500"));

            item.setCartPrice(manipulatedPrice);

            cartItemRepository.save(item);
        }
    }

    @Transactional
    public void updateQuantity(Long productId, int quantity) {

        CartItem item = cartItemRepository.findByProduct_Id(productId)
                .orElseThrow(() ->
                        new IllegalArgumentException("Cart item not found"));

        if (quantity <= 0) {

            cartItemRepository.delete(item);

            return;
        }

        item.setQuantity(quantity);

        cartItemRepository.save(item);
    }

    @Transactional
    public void removeFromCart(Long productId) {

        cartItemRepository.deleteByProduct_Id(productId);
    }

    /*
        CHECKOUT TOTAL
        Null-safe
    */

    public BigDecimal getCartTotal() {

        return cartItemRepository.findAll()
                .stream()
                .map(item -> {

                    BigDecimal price = item.getCartPrice();

                    if (price == null) {

                        price = item.getProduct().getPrice();
                    }

                    return price.multiply(
                            BigDecimal.valueOf(item.getQuantity())
                    );

                })
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }
}