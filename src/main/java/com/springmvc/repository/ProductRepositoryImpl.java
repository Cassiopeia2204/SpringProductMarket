package com.springmvc.repository;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.springmvc.domain.Product;
import com.springmvc.exception.ProductIdException;

@Repository
public class ProductRepositoryImpl implements ProductRepository {
	private JdbcTemplate template;
	@Autowired
	public void setJdbctemplate(DataSource dataSource) {
		this.template = new JdbcTemplate(dataSource);
	}
	
	private List<Product> listOfProducts = new ArrayList<Product>();
	
	public ProductRepositoryImpl() {
		Product product1 = new Product("P1234", "iPhone", 1000000);
		product1.setDescription("6.1 inch, 2556 x 1179 Super Retina XDR display, 48-megapixel iSight Camera");
		product1.setManufacturer("Apple");
		product1.setCategory("Smart Phone");
		product1.setUnitsInStock(1000);
		
		Product product2 = new Product("P1235", "LG PC ±×·¥", 1800000);
		product2.setDescription("17-inch, AGLR OLED display, 13 Generation Intel Core processors");
		product2.setManufacturer("LG");
		product2.setCategory("Notebook");
		product2.setUnitsInStock(1000);
		
		Product product3 = new Product("P1236", "Galaxy Tab S9", 800000);
		product3.setDescription("11-inch, AMOLED display, Octa-Core processor");
		product3.setManufacturer("Samsung");
		product3.setCategory("Tablet");
		product3.setUnitsInStock(1000);
		
		listOfProducts.add(product1);
		listOfProducts.add(product2);
		listOfProducts.add(product3);
	}

	@Override
	public List<Product> getAllProductList() {
		String SQL = "SELECT * FROM product";
		List<Product> listOfProducts = template.query(SQL, new ProductRowMapper());
		return listOfProducts;
	}

	@Override
	public List<Product> getProductListByCategory(String category) {
		List<Product> productsByCategory = new ArrayList<Product>();
		String SQL = "SELECT * FROM product where p_category LIKE '%" + category + "%'";
		productsByCategory = template.query(SQL, new ProductRowMapper());
//		for (int i = 0; i < listOfProducts.size(); i++) {
//			Product product = listOfProducts.get(i);
//
//            if (category.equalsIgnoreCase(product.getCategory()))
//            	productsByCategory.add(product); 
//        }
		return productsByCategory;
	}

	@Override
	public Set<Product> getProductListByFilter(Map<String, List<String>> filter) {
		Set<Product> productsByManufacturer = new HashSet<Product>();
		Set<Product> productsByCategory = new HashSet<Product>();
		
		Set<String> criterias = filter.keySet();
		
		if (criterias.contains("manufacturer")) {
            for (int j = 0; j < filter.get("manufacturer").size(); j++) { 
                 String manufacturerName = filter.get("manufacturer").get(j); 
                 String SQL = "SELECT * FROM product where p_manufacturer LIKE '%" + manufacturerName + "%'";
                 productsByManufacturer.addAll(template.query(SQL, new ProductRowMapper()));
            }
        }

        if (criterias.contains("category")) {
            for (int i = 0; i < filter.get("category").size(); i++) {
                String category = filter.get("category").get(i);
                String SQL = "SELECT * FROM product where p_category LIKE '%" + category + "%'";
                productsByCategory.addAll(template.query(SQL, new ProductRowMapper()));
            }
        }
		productsByCategory.retainAll(productsByManufacturer);
		return productsByCategory;
	}

	@Override
	public Product getProductById(String productId) {
		Product productInfo = null;
		String SQL = "SELECT count(*) FROM product where p_productId=?";
		int rowCount = template.queryForObject(SQL, Integer.class, productId);
		if (rowCount != 0) {
            SQL = "SELECT * FROM product where p_productId=?";
            productInfo = template.queryForObject(SQL, new Object[] { productId }, new ProductRowMapper());
        }
//		for(int i=0;i<listOfProducts.size();i++) {
//			Product product = listOfProducts.get(i);
//			if(product!=null && product.getProductId() != null && product.getProductId().equals(productId)) {
//				productInfo = product;
//				break;
//			}
//		}
        if (productInfo == null)
            throw new ProductIdException(productId);
		return productInfo;
	}

	@Override
	public void setNewProduct(Product product) {
		String SQL = "INSERT INTO product (p_productId, p_pname, p_unitPrice, p_description, p_manufacturer, p_category, p_unitsInStock, p_condition, p_fileName) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
		template.update(SQL, product.getProductId(), product.getPname(), product.getUnitPrice(), product.getDescription(), product.getManufacturer(), product.getCategory(), product.getUnitsInStock(), product.getCondition(), product.getFileName());
//		listOfProducts.add(product);
	}

	@Override
	public void setUpdateProduct(Product product) {
		if (product.getFileName() != null) {
            String SQL = "UPDATE product SET p_pname = ?, p_unitPrice = ?, p_description = ?, p_manufacturer = ?, p_category = ?, p_unitsInStock = ?, p_condition = ?, p_fileName  = ? where p_productId = ?";
            template.update(SQL, product.getPname(), product.getUnitPrice(), product.getDescription(), product.getManufacturer(), product.getCategory(), product.getUnitsInStock(), product.getCondition(), product.getFileName(), product.getProductId());
        } else if (product.getFileName() == null) {

        String SQL = "UPDATE product SET p_pname = ?, p_unitPrice = ?, p_description = ?, p_manufacturer = ?, p_category = ?, p_unitsInStock = ?, p_condition = ? where p_productId = ? ";

        template.update(SQL, product.getPname(), product.getUnitPrice(), product.getDescription(), product.getManufacturer(), product.getCategory(), product.getUnitsInStock(), product.getCondition(), product.getProductId());
        }
	}

	@Override
	public void setDeleteProduct(String productId) {
		String SQL = "DELETE from Product where p_productId = ? ";
		this.template.update(SQL, productId);
	}
	
	
}
