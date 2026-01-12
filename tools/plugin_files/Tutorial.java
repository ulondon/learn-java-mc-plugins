package project;

import org.bukkit.plugin.java.JavaPlugin;

import project.managers.PluginManager;
import project.listeners.HelloPlayer;

public class Tutorial extends JavaPlugin {
    
    @Override
    public void onEnable() {
        PluginManager.getInstance().initialize();
        registerListeners();

        getLogger().info("Tutorial plugin has been enabled!");
    }

    @Override
    public void onDisable() {
        getLogger().info("Tutorial plugin has been disabled!");
    }

    private void registerListeners() {
        getServer().getPluginManager().registerEvents(new HelloPlayer(), this);
    }
}
