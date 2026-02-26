package com.govalta.helloworld.service;

import org.springframework.stereotype.Service;
import java.util.ArrayList;
import java.util.List;

@Service
public class MessageService {

    private final List<String> messageHistory = new ArrayList<>();

    public String generateMessage(String prefix, String name) {
        String message = prefix + ", " + name + "!";
        messageHistory.add(message);
        return message;
    }

    public List<String> getMessageHistory() {
        return new ArrayList<>(messageHistory);
    }

    public int getMessageCount() {
        return messageHistory.size();
    }

    public void clearHistory() {
        messageHistory.clear();
    }
}
