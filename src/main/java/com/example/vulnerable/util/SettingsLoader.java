package com.example.vulnerable.util;

import com.example.vulnerable.model.AppSettings;
import org.yaml.snakeyaml.Yaml;
import org.yaml.snakeyaml.constructor.Constructor;
import org.yaml.snakeyaml.constructor.SafeConstructor;

import java.io.InputStream;
import java.util.Map;

public class SettingsLoader {

    public AppSettings load(InputStream in) {
        Yaml yaml = new Yaml(new Constructor(AppSettings.class));
        return yaml.load(in);
    }

    public Map<String, Object> loadRaw(String text) {
        Yaml yaml = new Yaml(new SafeConstructor());
        return yaml.load(text);
    }
}
