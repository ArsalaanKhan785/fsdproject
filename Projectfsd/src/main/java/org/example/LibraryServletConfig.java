package org.example;

import org.springframework.boot.web.servlet.ServletRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class LibraryServletConfig {

    @Bean
    public ServletRegistrationBean<BookServlet> bookServlet(
            BookService bookService) {

        return new ServletRegistrationBean<>(
                new BookServlet(bookService),
                "/books/*"
        );
    }
}