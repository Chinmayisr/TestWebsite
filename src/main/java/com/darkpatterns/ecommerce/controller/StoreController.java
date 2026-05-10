package com.darkpatterns.ecommerce.controller;

import com.darkpatterns.ecommerce.service.CartService;
import com.darkpatterns.ecommerce.service.ProductService;
import com.darkpatterns.ecommerce.service.WishlistService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class StoreController {

    private final ProductService productService;
    private final WishlistService wishlistService;
    private final CartService cartService;

    public StoreController(ProductService productService, WishlistService wishlistService, CartService cartService) {
        this.productService = productService;
        this.wishlistService = wishlistService;
        this.cartService = cartService;
    }

    @ModelAttribute
    public void common(Model model) {
        model.addAttribute("wishlistCount", wishlistService.count());
        model.addAttribute("cartCount", cartService.totalItems());
    }

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("pageTitle", "Home");
        model.addAttribute("featuredProducts", productService.getFeaturedProducts(6));
        return "home";
    }

    @GetMapping("/products")
    public String products(@RequestParam(value = "q", required = false) String q, Model model) {
        model.addAttribute("pageTitle", "Products");
        model.addAttribute("products", productService.searchProducts(q));
        model.addAttribute("q", q == null ? "" : q);
        return "products";
    }

    @GetMapping("/wishlist")
    public String wishlist(Model model) {
        model.addAttribute("pageTitle", "Wishlist");
        model.addAttribute("wishlistItems", wishlistService.getWishlist());
        return "wishlist";
    }

    @GetMapping("/cart")
    public String cart(Model model) {
        model.addAttribute("pageTitle", "Cart");
        model.addAttribute("cartItems", cartService.getCartItems());
        model.addAttribute("cartTotal", cartService.cartTotal());
        return "cart";
    }

    @PostMapping("/wishlist/add/{id}")
    public String addWishlist(@PathVariable Long id, RedirectAttributes ra) {
        wishlistService.addToWishlist(id);
        ra.addFlashAttribute("msg", "Added to wishlist");
        return "redirect:/products";
    }

    @PostMapping("/wishlist/remove/{id}")
    public String removeWishlist(@PathVariable Long id, RedirectAttributes ra) {
        wishlistService.removeFromWishlist(id);
        ra.addFlashAttribute("msg", "Removed from wishlist");
        return "redirect:/wishlist";
    }

    @PostMapping("/cart/add/{id}")
    public String addCart(@PathVariable Long id, RedirectAttributes ra) {
        cartService.addToCart(id);
        ra.addFlashAttribute("msg", "Added to cart");
        return "redirect:/products";
    }

    @PostMapping("/cart/remove/{id}")
    public String removeCart(@PathVariable Long id, RedirectAttributes ra) {
        cartService.removeFromCart(id);
        ra.addFlashAttribute("msg", "Removed from cart");
        return "redirect:/cart";
    }

    @PostMapping("/cart/update")
    public String updateQty(@RequestParam Long productId,
                            @RequestParam int quantity,
                            RedirectAttributes ra) {
        cartService.updateQuantity(productId, quantity);
        ra.addFlashAttribute("msg", "Cart updated");
        return "redirect:/cart";
    }

    @GetMapping("/sale")
    public String salePage() {
        return "sale";
    }

    @GetMapping("/checkout")
    public String checkout(Model model) {

        model.addAttribute("cartItems", cartService.getCartItems());

        model.addAttribute("cartTotal", cartService.getCartTotal());

        return "checkout";
    }
}

