package com.blog.util;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

public class DatabaseConnection {
    private static String url;
    private static String username;
    private static String password;
    private static boolean isInitialized = false;

    static {
        try (InputStream input = DatabaseConnection.class.getClassLoader().getResourceAsStream("db.properties")) {
            Properties prop = new Properties();
            if (input != null) {
                prop.load(input);
                url = prop.getProperty("db.url");
                String dbHost = System.getenv("DB_HOST");
                if (dbHost != null && !dbHost.trim().isEmpty()) {
                    url = url.replace("localhost", dbHost.trim());
                }
                username = prop.getProperty("db.username");
                password = prop.getProperty("db.password");
                Class.forName("com.mysql.cj.jdbc.Driver");
                isInitialized = true;
                System.out.println("Database driver loaded successfully. URL: " + url);
            } else {
                System.out.println("db.properties not found! Database mode will be disabled. Running in Memory Fallback Mode.");
            }
        } catch (Exception e) {
            System.err.println("Failed to initialize DatabaseConnection: " + e.getMessage());
        }
    }

    public static Connection getConnection() {
        if (!isInitialized) {
            return null;
        }
        try {
            return DriverManager.getConnection(url, username, password);
        } catch (Exception e) {
            System.err.println("Database connection failed. Falling back to In-Memory storage: " + e.getMessage());
            return null;
        }
    }
}
