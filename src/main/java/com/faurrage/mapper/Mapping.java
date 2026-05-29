package com.faurrage.mapper;

import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

@Component
public class Mapping {
    private final Map<String, Integer> type = new HashMap<>();
    private final Map<Integer, String> cigle = new HashMap<>();
    private final Map<String, Integer> cigleStatus = new HashMap<>();
    public Mapping(){
        type.put("Etude", 2);
        type.put("Faurrage", 4);

        cigle.put(1, "DC");
        cigle.put(2, "DEC");
        cigle.put(3, "DER");
        cigle.put(4, "DFC");

        cigleStatus.put("DC", 1);
        cigleStatus.put("DEC", 2);
        cigleStatus.put("DER", 3);
        cigleStatus.put("DFC", 4);
    }

    public Map<String, Integer> getType() {
        return type;
    }

    public Map<Integer, String> getCigle() {
        return cigle;
    }

    public Map<String, Integer> getCigleStatus() {
        return cigleStatus;
    }
}
