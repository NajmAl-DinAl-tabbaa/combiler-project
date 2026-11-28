
package com.simplestore.simplestore;

import com.simplestore.simplestore.model.Product;
import com.simplestore.simplestore.service.ProductService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import com.simplestore.simplestore.service.FileStorageService;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.math.BigDecimal;
@Controller
public class HomeController {

    private final ProductService productService;
    private final FileStorageService fileStorageService;
    public HomeController(ProductService productService,
                          FileStorageService fileStorageService) {
        this.productService = productService;
        this.fileStorageService = fileStorageService;
    }

    @GetMapping("/")
    public String home(Model model) {

        model.addAttribute("products", productService.getAllProducts());

        return "products";
    }


    @PostMapping("/products/add")
    public String addProduct(
            @RequestParam("name") String name,
            @RequestParam("price") BigDecimal price,
            @RequestParam("description") String description,
            @RequestParam("image") MultipartFile image
    ) throws IOException {

        String imageUrl = fileStorageService.saveImage(image);

        Product product = new Product(
                name,
                price,
                description,
                imageUrl
        );

        productService.addProduct(product);

        return "redirect:/";
    }


}
