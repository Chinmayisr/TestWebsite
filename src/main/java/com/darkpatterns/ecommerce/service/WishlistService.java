package com.darkpatterns.ecommerce.service;

import com.darkpatterns.ecommerce.entity.Product;
import com.darkpatterns.ecommerce.entity.WishlistItem;
import com.darkpatterns.ecommerce.repository.WishlistItemRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class WishlistService {

    private final WishlistItemRepository wishlistItemRepository;
    private final ProductService productService;

    public WishlistService(WishlistItemRepository wishlistItemRepository, ProductService productService) {
        this.wishlistItemRepository = wishlistItemRepository;
        this.productService = productService;
    }

    public List<WishlistItem> getWishlist() {
        return wishlistItemRepository.findAll();
    }

    public long count() {
        return wishlistItemRepository.count();
    }

    @Transactional
    public void addToWishlist(Long productId) {
        if (wishlistItemRepository.existsByProduct_Id(productId)) {
            return;
        }

        Product product = productService.findById(productId)
                .orElseThrow(() -> new IllegalArgumentException("Product not found"));

        wishlistItemRepository.save(WishlistItem.builder()
                .product(product)
                .addedAt(LocalDateTime.now())
                .build());
    }

    @Transactional
    public void removeFromWishlist(Long productId) {
        wishlistItemRepository.deleteByProduct_Id(productId);
    }
}