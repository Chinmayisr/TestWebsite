package com.darkpatterns.ecommerce.repository;

import com.darkpatterns.ecommerce.entity.WishlistItem;
import org.springframework.data.jpa.repository.JpaRepository;

public interface WishlistItemRepository extends JpaRepository<WishlistItem, Long> {
    boolean existsByProduct_Id(Long productId);
    void deleteByProduct_Id(Long productId);
}