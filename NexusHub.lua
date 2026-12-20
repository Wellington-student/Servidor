-- NEXUS HUB | Leviathan layout edition
-- Luau UI shell inspired by the supplied references.
-- All toggles/dropdowns/sliders edit local preferences only. They do not automate Blox Fruits,
-- teleport players, inject attacks, alter damage, fire remotes, or manipulate server events.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer
local parent = (gethui and gethui()) or player:WaitForChild("PlayerGui")

pcall(function()
    local old = parent:FindFirstChild("NexusHub")
    if old then old:Destroy() end
end)

local Theme = {
    bg = Color3.fromRGB(30, 30, 29),
    panel = Color3.fromRGB(43, 43, 41),
    panel2 = Color3.fromRGB(54, 54, 52),
    hover = Color3.fromRGB(64, 64, 61),
    border = Color3.fromRGB(75, 75, 71),
    cyan = Color3.fromRGB(74, 202, 235),
    text = Color3.fromRGB(239, 239, 235),
    muted = Color3.fromRGB(162, 162, 155),
    green = Color3.fromRGB(83, 211, 158),
    red = Color3.fromRGB(235, 104, 115)
}
local State = {}
local function create(class, props, parentObject)
    local object = Instance.new(class)
    for key, value in pairs(props or {}) do object[key] = value end
    object.Parent = parentObject
    return object
end
local function round(object, radius)
    create("UICorner", {CornerRadius = UDim.new(0, radius or 7)}, object)
end
local function outline(object)
    create("UIStroke", {Color = Theme.border, Thickness = 1, Transparency = 0.3}, object)
end
local function textLabel(parentObject, text, position, size, font, color, textSize)
    return create("TextLabel", {
        Position = position, Size = size, BackgroundTransparency = 1,
        Text = text, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center, Font = font or Enum.Font.GothamMedium,
        TextSize = textSize or 11, TextColor3 = color or Theme.text
    }, parentObject)
end

local gui = create("ScreenGui", {
    Name = "NexusHub", ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, parent)

local main = create("Frame", {
    Name = "Main", Size = UDim2.fromOffset(780, 535),
    Position = UDim2.new(0.5, -390, 0.5, -267),
    BackgroundColor3 = Theme.bg, BorderSizePixel = 0, ClipsDescendants = true
}, gui)
round(main, 13); outline(main)

local top = create("Frame", {
    Size = UDim2.new(1, 0, 0, 57),
    BackgroundColor3 = Color3.fromRGB(19, 23, 31), BorderSizePixel = 0
}, main)
local logo = create("Frame", {
    Position = UDim2.fromOffset(15, 11), Size = UDim2.fromOffset(35, 35),
    BackgroundColor3 = Theme.cyan, BorderSizePixel = 0
}, top)
round(logo, 8)
local logoText = textLabel(logo, "N", UDim2.fromScale(0,0), UDim2.fromScale(1,1), Enum.Font.GothamBlack, Theme.bg, 20)
logoText.TextXAlignment = Enum.TextXAlignment.Center
textLabel(top, "NEXUS HUB", UDim2.fromOffset(60, 7), UDim2.fromOffset(180, 24), Enum.Font.GothamBold, Theme.text, 16)
textLabel(top, "BLOX FRUITS  /  EXECUTOR EDITION", UDim2.fromOffset(61, 30), UDim2.fromOffset(250, 15), Enum.Font.GothamMedium, Theme.muted, 9)
local status = create("TextLabel", {
    Position = UDim2.new(1, -112, 0, 16), Size = UDim2.fromOffset(82, 24),
    BackgroundColor3 = Color3.fromRGB(28, 55, 48), Text = "●  READY",
    Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = Theme.green
}, top)
round(status, 10)
local minimize = create("TextButton", {
    Position = UDim2.new(1, -48, 0, 14), Size = UDim2.fromOffset(27, 27),
    BackgroundColor3 = Theme.panel2, Text = "—", Font = Enum.Font.GothamBold,
    TextSize = 15, TextColor3 = Theme.text, AutoButtonColor = false
}, top)
round(minimize, 7)
local close = create("TextButton", {
    Position = UDim2.new(1, -14, 0, 14), Size = UDim2.fromOffset(27, 27),
    BackgroundColor3 = Color3.fromRGB(66, 37, 43), Text = "×",
    Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = Theme.red,
    AutoButtonColor = false
}, top)
round(close, 7)
create("Frame", {
    Position = UDim2.fromOffset(0, 56), Size = UDim2.new(1,0,0,1),
    BackgroundColor3 = Theme.border, BorderSizePixel = 0
}, main)

local sidebar = create("Frame", {
    Position = UDim2.fromOffset(13, 70), Size = UDim2.new(0, 166, 1, -83),
    BackgroundColor3 = Color3.fromRGB(37, 37, 36), BorderSizePixel = 0
}, main)
round(sidebar, 9)
textLabel(sidebar, "NAVIGATION", UDim2.fromOffset(13, 8), UDim2.fromOffset(130, 18), Enum.Font.GothamBold, Theme.muted, 9)
local nav = create("ScrollingFrame", {
    Position = UDim2.fromOffset(7, 34), Size = UDim2.new(1, -14, 1, -42),
    BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
    ScrollBarImageColor3 = Theme.cyan, CanvasSize = UDim2.new()
}, sidebar)
local navLayout = create("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, nav)
navLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    nav.CanvasSize = UDim2.fromOffset(0, navLayout.AbsoluteContentSize.Y + 8)
end)

local content = create("Frame", {
    Position = UDim2.fromOffset(192, 71), Size = UDim2.new(1, -205, 1, -84),
    BackgroundTransparency = 1
}, main)
local heading = textLabel(content, "Leviathan", UDim2.fromOffset(0, 0), UDim2.new(1,0,0,31), Enum.Font.GothamBold, Theme.text, 23)
local subtitle = textLabel(content, "Travel, crew and event preferences", UDim2.fromOffset(1, 31), UDim2.new(1,0,0,19), Enum.Font.Gotham, Theme.muted, 10)
local page = create("ScrollingFrame", {
    Position = UDim2.fromOffset(0, 59), Size = UDim2.new(1,0,1,-59),
    BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
    ScrollBarImageColor3 = Theme.cyan, CanvasSize = UDim2.new()
}, content)
local pageLayout = create("UIListLayout", {Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder}, page)
pageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    page.CanvasSize = UDim2.fromOffset(0, pageLayout.AbsoluteContentSize.Y + 12)
end)

local sections = {
    Farming = {
        subtitle = "Level, mastery, boss and sea event preferences",
        groups = {
            {"SEA EVENT", {
                {"toggle","ESP Sea Events",false,"Visual preference only; no ESP overlay is connected."},
                {"dropdown","Select Sea Events To ESP","--",{"--","Terrorshark","Sea Beast","Ship Raid","Piranha"}},
                {"toggle","Dodge Terrorshark Skills",false,"Preference only; no dodge movement is executed."},
                {"toggle","Ship Dodge Damage",false,"Preference only; no boat control is connected."},
                {"toggle","Reset & Rebuy Boat",false,"Preference only; does not reset or purchase a boat."},
                {"toggle","Dragonstorm for Sea Events",false,"Preference only; no weapon input is sent."},
                {"toggle","Keep Farming Sea Events When CD is Ready",false,"Preference only; no farming loop is connected."},
                {"dropdown","Select Sea Events To Fight","--",{"--","Terrorshark","Sea Beast","Ship Raid","Piranha"}}
            }},
            {"LEVEL FARM", {
                {"toggle","Auto Farm Level",false,"Preference only; does not move or attack your character."},
                {"toggle","Auto Select Quest",false},
                {"toggle","Auto Complete Quest",false},
                {"toggle","Bring Mobs",false,"Preference only; NPCs are not moved."},
                {"dropdown","Farm Mode","Quest",{"Quest","Level","Nearest NPC"}},
                {"dropdown","Select Weapon","Melee",{"Melee","Sword","Fruit","Gun"}},
                {"number","Mob Height Offset",50,0,300}
            }},
            {"MASTERY", {
                {"toggle","Auto Fruit Mastery",false},
                {"toggle","Auto Gun Mastery",false},
                {"toggle","Auto Sword Mastery",false},
                {"toggle","Fruit M1",false},
                {"dropdown","Mastery Skill Keys","Z, X, C",{"Z, X, C","Z, X","X, C","Manual"}}
            }},
            {"BOSSES & MATERIALS", {
                {"toggle","Auto Farm Boss",false,"Preference only; bosses are not targeted or attacked."},
                {"dropdown","Boss Priority","Quest Boss",{"Quest Boss","Nearest Boss","Selected Boss"}},
                {"toggle","Show Material Checklist",true},
                {"dropdown","Select Material","Scrap",{"Scrap","Leather","Demonic Wisp","Vampire Fang","Conjured Cocoa","Mystic Droplet"}}
            }}
        }
    },
    Dungeon = {
        subtitle = "Dungeon setup, script settings and trinket preferences",
        groups = {
            {"TOGGLES", {
                {"toggle","Auto Start (Lobby + Combat)",false,"Preference only; does not start a lobby or raid."},
                {"toggle","Fruit OneShot Combo Planner",false,"Stores a manual combo preference; no damage manipulation."},
                {"toggle","Kill Aura Combo Reminder",false,"Reminder only; no aura or attack is executed."},
                {"toggle","Bring Mob Preference",false,"Preference only; NPC positions are not changed."},
                {"dropdown","Select Player","--",{"--","Party Member","Manual Selection"}},
                {"toggle","Follow Player Preference",false,"Preference only; your character does not follow anyone."},
                {"toggle","Backup Auto Card Reminder",false}
            }},
            {"SCRIPT SETTINGS", {
                {"dropdown","Language","English",{"English","Português","Español"}},
                {"dropdown","Select Difficulty","Hard",{"Normal","Hard"}},
                {"number","Tween Speed (No V4)",490,50,490},
                {"number","Mob Height Offset",50,0,100},
                {"number","Console Flight Delay (s)",9,1,15}
            }},
            {"RUN NOTIFICATIONS / WEBHOOK", {
                {"toggle","Send Run Notifications",false},
                {"input","Webhook URL",""}
            }},
            {"TRINKETS", {
                {"toggle","Show Trinket Checklist",true},
                {"dropdown","Preferred Trinket","Any",{"Any","Selected Trinket","Current Build"}}
            }}
        }
    },
    Leviathan = {
        subtitle = "Travel, crew and event preferences",
        groups = {
            {"TEAM & MODE", {
                {"dropdown","Mode Select","Captain",{"Captain","Crew"}},
                {"dropdown","Follow Player","--",{"--"}},
                {"button","Refresh Player List","Refreshes the visible player-name list only."}
            }},
            {"TRAVEL SETTINGS", {
                {"number","Boat Speed",180,1,500},
                {"number","Boat Height",100,0,300},
                {"number","Player Move Speed",185,1,500},
                {"dropdown","Return Method","Return by Boat",{"Return by Boat","Manual"}},
                {"toggle","Return after 10 km",true}
            }},
            {"MAIN", {
                {"dropdown","Leviathan Destination","Tiki",{"Tiki","Hydra Island","Great Tree"}},
                {"toggle","Ignite Lantern",false},
                {"toggle","Full Auto Leviathan",false,"Preference only — no game automation is connected."},
                {"toggle","Solo Sea Event Farming",false,"Preference only — no game automation is connected."},
                {"dropdown","Solo Sea Farm Boat","Beast Hunter",{"Beast Hunter","Other / manual"}},
                {"toggle","Auto Respawn",false,"Preference only — no respawn action is connected."},
                {"toggle","Walk on Water",false,"Preference only — no character movement is changed."}
            }}
        }
    },
    Combat = {
        subtitle = "Combat preferences and keybind planning",
        groups = {
            {"COMBAT SETTINGS", {
                {"dropdown","Select Weapon","Sword",{"Sword","Melee","Fruit","Gun"}},
                {"dropdown","Skill Keys (Melee)","Z, X, C",{"Z, X, C","Z, X","X, C","Manual"}},
                {"dropdown","Skill Keys (Sword)","Z, X",{"Z, X","Z","X","Manual"}},
                {"dropdown","Skill Keys (Fruit)","X",{"X","Z, X","Z, X, C, V","Manual"}},
                {"dropdown","Skill Keys (Gun)","Z, X",{"Z, X","Z","X","Manual"}},
                {"toggle","Fruit M1",false,"Preference only — no attack input is sent."},
                {"toggle","Silent aim (skills and shots)",false,"Not implemented; this toggle stores a local preference only."},
                {"toggle","Fast Attack",false,"Not implemented; this toggle stores a local preference only."},
                {"toggle","Dragonstorm for Farming",false,"Not implemented; this toggle stores a local preference only."},
                {"toggle","Dragonstorm vs Leviathan",false,"Not implemented; this toggle stores a local preference only."},
                {"toggle","Remove Fog",false,"Preference only; no game lighting changes are applied."}
            }},
            {"HUNT SETTINGS", {
                {"toggle","Keep Farming Sea Events When CD is Ready",false,"Preference only — no farming loop is connected."},
                {"dropdown","Select Sea Events To Fight","--",{"--","Terrorshark","Ship Raid","Piranha","Sea Beast"}}
            }}
        }
    },
    Performance = {
        subtitle = "Performance and character-state preferences",
        groups = {
            {"PERFORMANCE & EFFECTS", {
                {"toggle","Auto Fast Mode",false,"Preference only; no automatic game changes are applied."},
                {"toggle","FPS Boost",false,"Preference only; no rendering changes are applied."}
            }},
            {"HAKI & RACE", {
                {"toggle","Auto Buso (Haki)",false,"Not connected to in-game abilities."},
                {"toggle","Auto Ken (Observation)",false,"Not connected to in-game abilities."},
                {"toggle","Auto V3",false,"Not connected to in-game abilities."},
                {"toggle","Auto V4",false,"Not connected to in-game abilities."}
            }}
        }
    },
    Misc = {
        subtitle = "Inventory and crafting preferences",
        groups = {
            {"CRAFT & INVENTORY", {
                {"toggle","Auto Craft",false,"Preference only — does not craft or spend materials."},
                {"dropdown","Scroll Quality","None",{"None","Common","Rare","Legendary","Mythical"}},
                {"toggle","Auto Roll Fruit",false,"Preference only — no purchase or roll is triggered."},
                {"toggle","Auto Store Fruits",false,"Preference only — inventory is not changed."},
                {"toggle","Auto Close Gacha UI",false,"Preference only — no game UI is controlled."},
                {"toggle","Auto Unlock & Craft Mythical Scroll",false,"Preference only — no materials are spent."},
                {"button","Reset Stats","Stores a reminder; does not reset game stats."}
            }}
        }
    },
    Enchant = {
        subtitle = "Weapon enchant planning",
        groups = {
            {"ENCHANT SETTINGS", {
                {"toggle","Teleport to Enchant NPC",false,"Preference only — no teleport is performed."},
                {"status","Auto Enchant Status","Disabled"},
                {"dropdown","Weapon Type","Sword",{"Sword","Gun"}},
                {"dropdown","Weapon","Spikey Trident",{"Spikey Trident","Saddi","Shisui","Wando","Rengoku","Other / manual"}},
                {"button","Refresh Weapon List","Refreshes the local example list only."},
                {"dropdown","Stop after any selected enchant","Reaper",{"Reaper","Berserker","King","No preference"}},
                {"toggle","After 10 Mythical Scrolls, wait for next heart",false,"Preference only — no rolling or enchant action is connected."},
                {"button","Go to Tiki Spawn NPC and set spawn","Manual reminder only; no teleport or spawn change is performed."}
            }}
        }
    },
    Webhook = {
        subtitle = "Webhook details (stored locally in this session)",
        groups = {
            {"NOTIFICATION SETTINGS", {
                {"input","Webhook URL",""},
                {"toggle","Enable run notifications",false},
                {"toggle","Notify on Leviathan checklist completion",false},
                {"toggle","Notify on session notes",false},
                {"button","Copy Webhook URL","Copies the URL field if clipboard support is available. No request is sent."}
            }}
        }
    },
    Config = {
        subtitle = "Local configuration controls",
        groups = {
            {"CONFIGURATION", {
                {"button","Copy Current Settings","Copies current local preferences as JSON when clipboard support is available."},
                {"button","Reset Current Settings","Resets local preferences for this session."}
            }},
            {"ABOUT", {
                {"status","Build","NEXUS HUB · Leviathan layout"},
                {"status","Automation Status","UI-only build"}
            }}
        }
    },
    Announcement = {
        subtitle = "Project information and notices",
        groups = {
            {"ANNOUNCEMENT", {
                {"notice","NEXUS HUB","This build reproduces the option layout from your references. Interactive controls save local preferences, but game automation is not connected."},
                {"notice","SAFETY NOTE","Never paste unknown executor scripts from strangers or share account cookies, tokens, or passwords."}
            }}
        }
    }
}

local navButtons = {}
local activeCategory = "Leviathan"
local function headingCard(titleText)
    local frame = create("Frame", {
        Size = UDim2.new(1,-4,0,29), BackgroundTransparency = 1
    }, page)
    textLabel(frame, titleText, UDim2.fromOffset(1,0), UDim2.new(1,-4,1,0), Enum.Font.GothamBold, Theme.text, 13)
end
local function descriptionCard(titleText, desc)
    local frame = create("Frame", {
        Size = UDim2.new(1,-4,0,61), BackgroundColor3 = Theme.panel, BorderSizePixel = 0
    }, page)
    round(frame,7); outline(frame)
    textLabel(frame, titleText, UDim2.fromOffset(11,5), UDim2.new(1,-20,0,18), Enum.Font.GothamBold, Theme.text, 10)
    local d = textLabel(frame, desc, UDim2.fromOffset(11,24), UDim2.new(1,-20,0,31), Enum.Font.Gotham, Theme.muted, 9)
    d.TextWrapped = true
end
local function optionRow(height)
    local frame = create("Frame", {
        Size = UDim2.new(1,-4,0,height), BackgroundColor3 = Theme.panel,
        BorderSizePixel = 0
    }, page)
    round(frame,7); outline(frame)
    return frame
end
local function addToggle(labelText, key, defaultValue, helpText)
    local row = optionRow(helpText and 57 or 43)
    textLabel(row, labelText, UDim2.fromOffset(11, helpText and 4 or 0), UDim2.new(1,-85,0,helpText and 24 or 43), Enum.Font.GothamSemibold, Theme.text, 10)
    if helpText then
        local d = textLabel(row, helpText, UDim2.fromOffset(11,27), UDim2.new(1,-24,0,23), Enum.Font.Gotham, Theme.muted, 8)
        d.TextWrapped = true
    end
    local enabled = State[key]
    if enabled == nil then enabled = defaultValue or false end
    local button = create("TextButton", {
        Position = UDim2.new(1,-52,0,helpText and 17 or 10),
        Size = UDim2.fromOffset(40,22),
        BackgroundColor3 = enabled and Theme.cyan or Theme.panel2,
        Text = "", AutoButtonColor = false
    }, row)
    round(button,11)
    local knob = create("Frame", {
        Position = enabled and UDim2.fromOffset(21,3) or UDim2.fromOffset(3,3),
        Size = UDim2.fromOffset(16,16),
        BackgroundColor3 = Color3.fromRGB(245,245,245), BorderSizePixel = 0
    }, button)
    round(knob,9)
    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        State[key] = enabled
        button.BackgroundColor3 = enabled and Theme.cyan or Theme.panel2
        knob.Position = enabled and UDim2.fromOffset(21,3) or UDim2.fromOffset(3,3)
    end)
end
local function addDropdown(labelText, key, defaultValue, choices)
    local row = optionRow(43)
    textLabel(row, labelText, UDim2.fromOffset(11,0), UDim2.new(.52,-10,1,0), Enum.Font.GothamSemibold, Theme.text, 10)
    local index = State[key] or table.find(choices, defaultValue) or 1
    local button = create("TextButton", {
        Position = UDim2.new(1,-166,0,6), Size = UDim2.fromOffset(154,31),
        BackgroundColor3 = Theme.panel2, Text = tostring(choices[index]).."  ▾",
        Font = Enum.Font.GothamSemibold, TextSize = 9, TextColor3 = Theme.text,
        AutoButtonColor = false
    }, row)
    round(button,6)
    button.MouseButton1Click:Connect(function()
        index = index % #choices + 1
        State[key] = index
        button.Text = tostring(choices[index]).."  ▾"
    end)
end
local function addNumber(labelText, key, defaultValue, minValue, maxValue)
    local row = optionRow(43)
    textLabel(row, labelText, UDim2.fromOffset(11,0), UDim2.new(.52,-10,1,0), Enum.Font.GothamSemibold, Theme.text, 10)
    local box = create("TextBox", {
        Position = UDim2.new(1,-166,0,6), Size = UDim2.fromOffset(154,31),
        BackgroundColor3 = Theme.panel2, Text = tostring(State[key] or defaultValue),
        PlaceholderText = tostring(defaultValue), ClearTextOnFocus = false,
        Font = Enum.Font.GothamSemibold, TextSize = 10, TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)
    round(box,6)
    box.FocusLost:Connect(function()
        local n = tonumber(box.Text)
        if not n then n = defaultValue end
        n = math.clamp(math.floor(n), minValue, maxValue)
        State[key] = n; box.Text = tostring(n)
    end)
end
local function addInput(labelText, key, defaultValue)
    local row = optionRow(48)
    textLabel(row, labelText, UDim2.fromOffset(11,0), UDim2.new(.35,0,1,0), Enum.Font.GothamSemibold, Theme.text, 10)
    local box = create("TextBox", {
        Position = UDim2.new(.35,5,0,7), Size = UDim2.new(.65,-16,0,33),
        BackgroundColor3 = Theme.panel2, Text = State[key] or defaultValue,
        PlaceholderText = "Paste URL here", ClearTextOnFocus = false,
        Font = Enum.Font.Gotham, TextSize = 9, TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)
    round(box,6)
    box.FocusLost:Connect(function() State[key] = box.Text end)
end
local function addStatus(labelText, value)
    local row = optionRow(43)
    textLabel(row, labelText, UDim2.fromOffset(11,0), UDim2.new(.6,0,1,0), Enum.Font.GothamSemibold, Theme.text, 10)
    local val = textLabel(row, value, UDim2.new(1,-160,0,0), UDim2.fromOffset(148,43), Enum.Font.GothamBold, Theme.cyan, 10)
    val.TextXAlignment = Enum.TextXAlignment.Right
end
local function addButton(labelText, desc)
    local row = optionRow(desc and 55 or 43)
    local button = create("TextButton", {
        Position = UDim2.fromOffset(8, desc and 7 or 6),
        Size = UDim2.new(1,-16,0,desc and 25 or 31),
        BackgroundColor3 = Theme.panel2, Text = labelText.."   ›",
        Font = Enum.Font.GothamSemibold, TextSize = 10,
        TextColor3 = Theme.text, TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    }, row)
    round(button,6)
    if desc then
        local d = textLabel(row, desc, UDim2.fromOffset(10,34), UDim2.new(1,-20,0,16), Enum.Font.Gotham, Theme.muted, 8)
        d.TextWrapped = true
    end
    button.MouseButton1Click:Connect(function()
        if labelText == "Refresh Player List" then
            local names = {}
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player then table.insert(names,p.Name) end
            end
            State["VisiblePlayerList"] = #names > 0 and table.concat(names,", ") or "No other players found"
            button.Text = "Player List: "..State["VisiblePlayerList"].."   ›"
        elseif labelText == "Copy Webhook URL" then
            local url = State["webhook_url"] or ""
            if url ~= "" and setclipboard then pcall(setclipboard,url) end
            button.Text = url ~= "" and "Webhook URL copied (if supported)" or "Enter a URL first"
        elseif labelText == "Copy Current Settings" then
            local ok, encoded = pcall(function() return HttpService:JSONEncode(State) end)
            if ok and setclipboard then pcall(setclipboard,encoded) end
            button.Text = ok and "Settings copied (if supported)" or "Could not encode settings"
        elseif labelText == "Reset Current Settings" then
            table.clear(State)
            button.Text = "Local preferences reset"
        else
            button.Text = labelText.." · reminder only"
        end
    end)
end
local function addNotice(titleText, bodyText)
    local row = optionRow(80)
    textLabel(row, titleText, UDim2.fromOffset(11,5), UDim2.new(1,-22,0,20), Enum.Font.GothamBold, Theme.cyan, 10)
    local bodyLabel = textLabel(row, bodyText, UDim2.fromOffset(11,28), UDim2.new(1,-22,0,44), Enum.Font.Gotham, Theme.muted, 9)
    bodyLabel.TextWrapped = true
    bodyLabel.TextYAlignment = Enum.TextYAlignment.Top
end

local function clearPage()
    for _, child in ipairs(page:GetChildren()) do
        if not child:IsA("UIListLayout") then child:Destroy() end
    end
end
local function render(category)
    activeCategory = category
    local data = sections[category]
    heading.Text = category
    subtitle.Text = data.subtitle
    clearPage()
    for _, group in ipairs(data.groups) do
        headingCard(group[1])
        for _, opt in ipairs(group[2]) do
            local kind = opt[1]
            if kind == "toggle" then
                addToggle(opt[2], category.."_"..opt[2], opt[3], opt[4])
            elseif kind == "dropdown" then
                addDropdown(opt[2], category.."_"..opt[2], opt[3], opt[4])
            elseif kind == "number" then
                addNumber(opt[2], category.."_"..opt[2], opt[3], opt[4], opt[5])
            elseif kind == "input" then
                addInput(opt[2], "webhook_url", opt[3])
            elseif kind == "button" then
                addButton(opt[2], opt[3])
            elseif kind == "status" then
                addStatus(opt[2], opt[3])
            elseif kind == "notice" then
                addNotice(opt[2], opt[3])
            end
        end
    end
    for name, button in pairs(navButtons) do
        local selected = name == category
        button.BackgroundColor3 = selected and Color3.fromRGB(57,61,61) or Color3.fromRGB(37,37,36)
        button.TextColor3 = selected and Theme.text or Theme.muted
        local marker = button:FindFirstChild("Marker")
        if marker then marker.BackgroundTransparency = selected and 0 or 1 end
    end
    page.CanvasPosition = Vector2.new(0,0)
end

local categories = {
    {"Farming","⌁"},{"Dungeon","⚔"},{"Leviathan","⚓"},{"Combat","✦"},
    {"Performance","◫"},{"Misc","◇"},{"Enchant","✧"},
    {"Webhook","↗"},{"Config","⚙"},{"Announcement","◉"}
}
for index, item in ipairs(categories) do
    local name, symbol = item[1], item[2]
    local button = create("TextButton", {
        Size = UDim2.new(1,0,0,36), BackgroundColor3 = Color3.fromRGB(37,37,36),
        Text = "   "..symbol.."   "..name, TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamSemibold, TextSize = 10, TextColor3 = Theme.muted,
        AutoButtonColor = false, LayoutOrder = index
    }, nav)
    round(button,6)
    local marker = create("Frame", {
        Name = "Marker", Position = UDim2.fromOffset(0,7), Size = UDim2.fromOffset(3,22),
        BackgroundColor3 = Theme.cyan, BackgroundTransparency = 1, BorderSizePixel = 0
    }, button)
    round(marker,2)
    navButtons[name] = button
    button.MouseButton1Click:Connect(function() render(name) end)
end

local dragging, dragStart, startPosition
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true; dragStart = input.Position; startPosition = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPosition.X.Scale,startPosition.X.Offset+delta.X,startPosition.Y.Scale,startPosition.Y.Offset+delta.Y)
    end
end)
local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized; content.Visible = not minimized
    main.Size = minimized and UDim2.fromOffset(780,57) or UDim2.fromOffset(780,535)
    minimize.Text = minimized and "+" or "—"
end)
close.MouseButton1Click:Connect(function() gui:Destroy() end)
UIS.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end)

render("Leviathan")
print("[NEXUS HUB] Leviathan layout loaded. RightShift toggles visibility.")
