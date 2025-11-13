package com.springmvc.exception;

@SuppressWarnings("serial")
public class ProductIdException extends RuntimeException {
	private String productId;

	public ProductIdException(String productId) {
		super();
		this.productId = productId;
	}

	public String getProductId() {
		return productId;
	}
}