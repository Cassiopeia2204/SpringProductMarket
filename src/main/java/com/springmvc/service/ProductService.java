package com.springmvc.service;

import java.util.List;
import java.util.Map;
import java.util.Set;

import com.springmvc.domain.Product;

public interface ProductService {
	List<Product> getAllProductList();
	List<Product> getProductListByCategory(String category);
	Set<Product> getProductListByFilter(Map<String, List<String>> filter);
	Product getProductById(String productId);
	void setNewProduct(Product product);
	void setUpdateProduct(Product product);
	void setDeleteProduct(String productId);
}