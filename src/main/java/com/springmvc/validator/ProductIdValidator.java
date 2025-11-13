package com.springmvc.validator;

import javax.validation.ConstraintValidator;
import javax.validation.ConstraintValidatorContext;

import org.springframework.beans.factory.annotation.Autowired;

import com.springmvc.domain.Product;
import com.springmvc.exception.ProductIdException;
import com.springmvc.service.ProductService;

public class ProductIdValidator implements ConstraintValidator<ProductId, String> {
	@Autowired
	private ProductService productService;
	
	public boolean isValid(String value, ConstraintValidatorContext context) {
		Product product;
		try {
			product = productService.getProductById(value);
		}catch(ProductIdException e){
			return false;
		}
		if(product!=null) {
			return false;
		}
		return true;
	}
}