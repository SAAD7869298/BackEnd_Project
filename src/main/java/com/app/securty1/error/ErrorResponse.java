package com.app.securty1.error;

public record ErrorResponse(int statusCode, String message, String description) {
}
