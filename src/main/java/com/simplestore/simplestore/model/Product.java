
package com.simplestore.simplestore.model;

import java.math.BigDecimal;

public class Product {

    private String name;
    private BigDecimal price;
    private String description;
    private String imageUrl;

    public Product(String name, BigDecimal price, String description, String imageUrl) {
        this.name = name;
        this.price = price;
        this.description = description;
        this.imageUrl = imageUrl;
    }

    public String getName() {
        return name;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public String getDescription() {
        return description;
    }

    public String getImageUrl() {
        return imageUrl;
    }
}
