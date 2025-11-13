package com.springmvc.service;

import java.util.List;
import java.util.Map;
import java.util.Set;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.springmvc.domain.Product;
import com.springmvc.repository.ProductRepository;

@Service
public class ProductServiceImpl implements ProductService {
	@Autowired
	private ProductRepository productRepository;

	@Override
	public List<Product> getAllProductList() {
		return productRepository.getAllProductList();
	}

	@Override
	public List<Product> getProductListByCategory(String category) {
		List<Product> productsByCategory = productRepository.getProductListByCategory(category);
		return productsByCategory;
	}

	@Override
	public Set<Product> getProductListByFilter(Map<String, List<String>> filter) {
		Set<Product> productsByFilter = productRepository.getProductListByFilter(filter);
		return productsByFilter;
	}

	@Override
	public Product getProductById(String productId) {
		Product productById = productRepository.getProductById(productId);
		return productById;
	}

	@Override
	public void setNewProduct(Product product) {
		productRepository.setNewProduct(product);
	}

	@Override
	public void setUpdateProduct(Product product) {
		productRepository.setUpdateProduct(product);
	}

	@Override
	public void setDeleteProduct(String productId) {
		productRepository.setDeleteProduct(productId);
	}
	
}