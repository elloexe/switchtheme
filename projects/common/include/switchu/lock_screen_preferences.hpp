#pragma once
#include <nlohmann/json.hpp>
#include <filesystem>
#include <fstream>
#include <string>

namespace switchu::lock_screen {
inline bool enabled() {
    std::string frontend;
    std::getline(std::ifstream("sdmc:/config/CardsNX/frontend.txt"), frontend);
    if (frontend.empty() || frontend.rfind("cards", 0) == 0) { // Ello: cards by default
        std::ifstream in("sdmc:/config/CardsNX/settings.json");
        if (!in) return true; // Ello: on by default
        const auto settings = nlohmann::json::parse(in, nullptr, false);
        if (!settings.is_object()) return true;
        const auto at = settings.find("lockScreen");
        return at == settings.end() || !at->is_boolean() || at->get<bool>();
    }
    std::error_code ec;
    return std::filesystem::exists("sdmc:/config/CardsNX/lock_screen", ec);
}
}
