package com.springmvc.validator;

import org.springframework.stereotype.Component;
import org.springframework.validation.Errors;
import org.springframework.validation.Validator;

import com.springmvc.domain.Product;

@Component
public class UnitsInStockValidator implements Validator{
	public boolean supports(Class<?> clazz) {
		return Product.class.isAssignableFrom(clazz);
	}
	public void validate(Object target, Errors errors) {
		Product product = (Product) target;
		if(product.getUnitPrice() >= 10000 && product.getUnitsInStock() > 99) {
			errors.rejectValue("unitsInStock", "UnitsInStockValidator.message");
		}
	}
}