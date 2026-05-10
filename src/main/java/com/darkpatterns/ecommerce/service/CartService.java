package com.darkpatterns.ecommerce.service;

import com.darkpatterns.ecommerce.entity.CartItem;
import com.darkpatterns.ecommerce.entity.Product;
import com.darkpatterns.ecommerce.repository.CartItemRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class CartService {

    private final CartItemRepository cartItemRepository;
    private final ProductService productService;

    public CartService(CartItemRepository cartItemRepository, ProductService productService) {
        this.cartItemRepository = cartItemRepository;
        this.productService = productService;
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

    public BigDecimal cartTotal() {
        return cartItemRepository.findAll()
                .stream()
                .map(item -> item.getProduct().getPrice()
                        .multiply(BigDecimal.valueOf(item.getQuantity())))
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    @Transactional
    public void addToCart(Long productId) {
        Product product = productService.findById(productId)
                .orElseThrow(() -> new IllegalArgumentException("Product not found"));

        CartItem item = cartItemRepository.findByProduct_Id(productId).orElse(null);

        if (item == null) {
            item = CartItem.builder()
                    .product(product)
                    .quantity(1)
                    .addedAt(LocalDateTime.now())
                    .build();
        } else {
            item.setQuantity(item.getQuantity() + 1);
        }

        cartItemRepository.save(item);
    }

    @Transactional
    public void updateQuantity(Long productId, int quantity) {
        CartItem item = cartItemRepository.findByProduct_Id(productId)
                .orElseThrow(() -> new IllegalArgumentException("Cart item not found"));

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
}