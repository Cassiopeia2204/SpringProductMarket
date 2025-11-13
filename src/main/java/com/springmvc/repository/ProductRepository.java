package com.springmvc.repository;

import java.util.List;
import java.util.Map;
import java.util.Set;

import com.springmvc.domain.Product;

public interface ProductRepository {
	List<Product> getAllProductList();
	List<Product> getProductListByCategory(String category);
	Set<Product> getProductListByFilter(Map<String, List<String>> filter);
	Product getProductById(String productId);
	void setNewProduct(Product product);
	void setUpdateProduct(Product product);
	void setDeleteProduct(String productId);
}
