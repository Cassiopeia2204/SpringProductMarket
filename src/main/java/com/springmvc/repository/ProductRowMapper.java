package com.springmvc.repository;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.springmvc.domain.Product;

public class ProductRowMapper implements RowMapper<Product>{
	public Product mapRow(ResultSet rs, int rowNum) throws SQLException{
		Product product = new Product();
		product.setProductId(rs.getString(1));
		product.setPname(rs.getString(2));
		product.setUnitPrice(rs.getInt(3));
		product.setDescription(rs.getString(4));
		product.setManufacturer(rs.getString(5));
		product.setCategory(rs.getString(6));
		product.setUnitsInStock(rs.getLong(7));
		product.setCondition(rs.getString(8));
		product.setFileName(rs.getString(9));
		return product;
	}
}