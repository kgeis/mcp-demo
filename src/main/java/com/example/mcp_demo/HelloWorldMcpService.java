package com.example.mcp_demo;

import org.springaicommunity.mcp.annotation.McpTool;
import org.springframework.stereotype.Service;

@Service
public class HelloWorldMcpService {

    @McpTool(name = "hello_world", description = "A simple hello world tool that greets the user")
    public String helloWorld(String name) {
        return "Hello, " + (name != null ? name : "World") + "! Welcome to Spring AI MCP!";
    }
}
