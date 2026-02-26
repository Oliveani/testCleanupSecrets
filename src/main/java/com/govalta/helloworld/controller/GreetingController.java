package com.govalta.helloworld.controller;

import com.govalta.helloworld.service.MessageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/greeting")
public class GreetingController {

    @Autowired
    private MessageService messageService;

    @GetMapping
    public GreetingResponse getGreeting(@RequestParam(defaultValue = "World") String name) {
        String message = messageService.generateMessage("Hello", name);
        return new GreetingResponse(message);
    }

    @PostMapping
    public GreetingResponse customGreeting(@RequestBody GreetingRequest request) {
        String message = messageService.generateMessage(
            request.getGreetingType(), 
            request.getName());
        return new GreetingResponse(message);
    }

    @GetMapping("/history")
    public List<String> getHistory() {
        return messageService.getMessageHistory();
    }

    @GetMapping("/count")
    public int getMessageCount() {
        return messageService.getMessageCount();
    }

    static class GreetingRequest {
        private String greetingType;
        private String name;

        public String getGreetingType() {
            return greetingType;
        }

        public void setGreetingType(String greetingType) {
            this.greetingType = greetingType;
        }

        public String getName() {
            return name;
        }

        public void setName(String name) {
            this.name = name;
        }
    }

    static class GreetingResponse {
        private String message;
        private long timestamp;

        public GreetingResponse(String message) {
            this.message = message;
            this.timestamp = System.currentTimeMillis();
        }

        public String getMessage() {
            return message;
        }

        public long getTimestamp() {
            return timestamp;
        }
    }
}
