local function sendToDiscord(title, message, color)
    if not Config or not Config.WebhookURL or Config.WebhookURL == "" or Config.WebhookURL == "MASUKKAN_WEBHOOK_DISCORD_DISINI" then
        print("[discord-logger] Webhook URL belum diatur di config.lua")
        return
    end

    local embed = {
        {
            ["title"] = title,
            ["description"] = message,
            ["color"] = color,
            ["footer"] = {
                ["text"] = os.date("%Y-%m-%d %H:%M:%S")
            }
        }
    }

    local payload = json.encode({
        username = Config.BotName,
        embeds = embed
    })

    PerformHttpRequest(Config.WebhookURL, function(statusCode, text, headers)
        if statusCode ~= 204 and statusCode ~= 200 then
            print("[discord-logger] Gagal kirim log. Status: " .. tostring(statusCode))
        end
    end, 'POST', payload, { ['Content-Type'] = 'application/json' })
end

AddEventHandler('playerConnecting', function(name, setKickReason, deferrals)
    local src = source
    local ping = GetPlayerPing(src)
    local msg = string.format("Player: **%s**\nPing: %sms", name, ping)
    sendToDiscord("Player Connecting", msg, Config.Colors.join)
end)

AddEventHandler('playerDropped', function(reason)
    local src = source
    local name = GetPlayerName(src) or "Unknown"
    local msg = string.format("Player: **%s**\nReason: %s", name, reason)
    sendToDiscord("Player Disconnected", msg, Config.Colors.leave)
end)

RegisterCommand('logtest', function(source, args, rawCommand)
    local text = table.concat(args, " ")
    if text == "" then
        text = "Tes webhook dari FiveM server berhasil."
    end
    sendToDiscord("Test Log", text, Config.Colors.test)
    print("[discord-logger] Test log terkirim.")
end, true)