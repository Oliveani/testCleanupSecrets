package com.govalta.helloworld.service;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class MessageServiceTest {

    private MessageService messageService;

    @BeforeEach
    void setUp() {
        messageService = new MessageService();
    }

    @Test
    void testGenerateMessage() {
        String result = messageService.generateMessage("Hello", "World");
        assertEquals("Hello, World!", result);
    }

    @Test
    void testGenerateMessageWithDifferentGreeting() {
        String result = messageService.generateMessage("Hi", "Alice");
        assertEquals("Hi, Alice!", result);
    }

    @Test
    void testMessageHistory() {
        messageService.generateMessage("Hello", "Bob");
        messageService.generateMessage("Hi", "Carol");
        
        List<String> history = messageService.getMessageHistory();
        assertEquals(2, history.size());
        assertEquals("Hello, Bob!", history.get(0));
        assertEquals("Hi, Carol!", history.get(1));
    }

    @Test
    void testMessageCount() {
        assertEquals(0, messageService.getMessageCount());
        
        messageService.generateMessage("Hello", "Test");
        assertEquals(1, messageService.getMessageCount());
        
        messageService.generateMessage("Hi", "Test");
        assertEquals(2, messageService.getMessageCount());
    }

    @Test
    void testClearHistory() {
        messageService.generateMessage("Hello", "Test");
        messageService.generateMessage("Hi", "Test");
        assertEquals(2, messageService.getMessageCount());
        
        messageService.clearHistory();
        assertEquals(0, messageService.getMessageCount());
        assertTrue(messageService.getMessageHistory().isEmpty());
    }
}
