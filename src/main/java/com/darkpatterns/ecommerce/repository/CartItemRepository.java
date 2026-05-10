package com.darkpatterns.ecommerce.repository;

import com.darkpatterns.ecommerce.entity.CartItem;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface CartItemRepository extends JpaRepository<CartItem, Long> {
    Optional<CartItem> findByProduct_Id(Long productId);
    void deleteByProduct_Id(Long productId);
}