package com.darkpatterns.ecommerce.service;

import com.darkpatterns.ecommerce.entity.Product;
import com.darkpatterns.ecommerce.repository.ProductRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ProductService {

    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }

    public List<Product> searchProducts(String q) {
        if (q == null || q.trim().isEmpty()) {
            return productRepository.findAll();
        }
        return productRepository.findByNameContainingIgnoreCaseOrCategoryContainingIgnoreCaseOrDescriptionContainingIgnoreCase(
                q.trim(), q.trim(), q.trim()
        );
    }

    public List<Product> getFeaturedProducts(int limit) {
        return productRepository.findAll().stream().limit(limit).toList();
    }

    public Optional<Product> findById(Long id) {
        return productRepository.findById(id);
    }
}