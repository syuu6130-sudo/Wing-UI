-- Wind UI 完全功能示例脚本
-- 说明：创建一个具有多种交互元素的功能性菜单

-- 1. 加载 Wind UI 库 [citation:1][citation:4]
local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/refs/heads/main/Example.lua"))()

-- 2. 为玩家创建UI容器
local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local MainScreenGui = Instance.new("ScreenGui")
MainScreenGui.Parent = PlayerGui

-- 3. 创建一个主窗口
local MainWindow = WindUI.new(MainScreenGui, {
    Title = "📊 游戏设置中心",  -- 窗口标题
    Size = UDim2.new(0, 500, 0, 450),  -- 窗口大小：宽500，高450
    Position = UDim2.new(0.5, -250, 0.5, -225), -- 窗口位置：屏幕居中
    Resizable = true,  -- 允许玩家调整窗口大小
    Minimizable = true  -- 允许最小化窗口
})

-- 4. 添加各种UI元素和功能

-- 4.1 添加段落标签（用于说明）
local DescriptionLabel = MainWindow:AddLabel({
    Text = "欢迎来到游戏设置中心！在这里可以调整你的游戏体验。所有更改会自动保存。",
    TextSize = 14,
    TextColor3 = Color3.fromRGB(220, 220, 220),
    Padding = {Top = 10, Bottom = 20}  -- 添加上下边距
})

-- 4.2 添加开关选项 (Toggle)
local MusicToggle = MainWindow:AddToggle({
    Text = "🎵 游戏背景音乐 (BGM)",
    Default = true,  -- 默认状态为开启
    Callback = function(IsEnabled)
        -- 这里是开关状态变化时的回调函数
        print("背景音乐状态: " .. tostring(IsEnabled))
        -- 实际应用中，这里可以控制游戏音乐的播放/暂停
        if IsEnabled then
            game:GetService("SoundService").BackgroundMusic:Play()
        else
            game:GetService("SoundService").BackgroundMusic:Stop()
        end
    end
})

local EffectsToggle = MainWindow:AddToggle({
    Text = "✨ 屏幕特效",
    Default = false,
    Callback = function(IsEnabled)
        print("屏幕特效状态: " .. tostring(IsEnabled))
        -- 这里可以控制粒子效果、镜头特效等的开关
    end
})

-- 4.3 添加滑块 (Slider) - 用于调整数值
local VolumeSlider = MainWindow:AddSlider({
    Text = "🔊 音效音量",
    Default = 70,    -- 默认值 70%
    Min = 0,         -- 最小值 0%
    Max = 100,       -- 最大值 100%
    Callback = function(Value)
        -- 当滑块值改变时，实时调整音量
        local AdjustedVolume = Value / 100  -- 转换为0-1范围
        print("音效音量设置为: " .. Value .. "%")
        game:GetService("SoundService").SoundEffects.Volume = AdjustedVolume
    end
})

local BrightnessSlider = MainWindow:AddSlider({
    Text = "💡 游戏亮度",
    Default = 50,
    Min = 10,
    Max = 100,
    Callback = function(Value)
        print("游戏亮度设置为: " .. Value .. "%")
        -- 这里可以调整游戏照明或后期处理效果
    end
})

-- 4.4 添加下拉选择框 (Dropdown)
local DifficultyDropdown = MainWindow:AddDropdown({
    Text = "🎮 游戏难度",
    Options = {"简单", "中等", "困难", "专家"},
    Default = "中等",
    Callback = function(SelectedOption)
        print("选择的游戏难度: " .. SelectedOption)
        -- 这里可以根据难度调整游戏参数
        local DifficultySettings = {
            ["简单"] = {EnemyHealth = 0.7, SpawnRate = 0.5},
            ["中等"] = {EnemyHealth = 1.0, SpawnRate = 1.0},
            ["困难"] = {EnemyHealth = 1.5, SpawnRate = 1.5},
            ["专家"] = {EnemyHealth = 2.0, SpawnRate = 2.0}
        }
        local Settings = DifficultySettings[SelectedOption]
        if Settings then
            -- 应用难度设置到游戏
            game:GetService("ReplicatedStorage").GameSettings.Difficulty.Value = SelectedOption
        end
    end
})

-- 4.5 添加按钮 (Button)
local SaveButton = MainWindow:AddButton({
    Text = "💾 保存所有设置",
    Callback = function()
        -- 模拟保存设置的过程
        print("正在保存游戏设置...")
        
        -- 显示操作成功的通知（如果Wind UI支持Notify功能）[citation:1]
        MainWindow:Notify({
            Title = "保存成功",
            Text = "所有游戏设置已保存到云端。",
            Duration = 3  -- 通知显示3秒
        })
        
        -- 这里可以添加将设置数据发送到服务器保存的代码
        -- game:GetService("ReplicatedStorage").SaveSettings:FireServer(CurrentSettings)
    end
})

local RewardButton = MainWindow:AddButton({
    Text = "🎁 领取每日奖励",
    Callback = function()
        print("尝试领取每日奖励...")
        
        -- 模拟奖励领取过程
        local Success = math.random() > 0.2  -- 80%成功率
        
        if Success then
            MainWindow:Notify({
                Title = "奖励领取成功！",
                Text = "你获得了100金币和1个神秘宝箱。",
                Duration = 4
            })
            
            -- 添加奖励到玩家账户
            local Player = game.Players.LocalPlayer
            local Leaderstats = Player:FindFirstChild("leaderstats")
            if Leaderstats then
                local Coins = Leaderstats:FindFirstChild("Coins")
                if Coins then
                    Coins.Value = Coins.Value + 100
                end
            end
        else
            MainWindow:Notify({
                Title = "领取失败",
                Text = "今日奖励已领取，请明天再来！",
                Duration = 3
            })
        end
    end
})

-- 4.6 添加输入框 (TextBox) - 用于玩家输入
local PlayerNameInput = MainWindow:AddInput({
    Text = "👤 角色昵称",
    Placeholder = "请输入你的角色昵称...",
    Default = game.Players.LocalPlayer.Name,
    Callback = function(InputText)
        if InputText and #InputText > 0 then
            print("新的角色昵称: " .. InputText)
            -- 这里可以更新玩家显示名称
            game:GetService("ReplicatedStorage").ChangePlayerName:FireServer(InputText)
        end
    end
})

-- 4.7 添加一个分割线，使UI更有组织性
MainWindow:AddSeparator({
    Text = "高级设置",
    Padding = {Top = 20, Bottom = 10}
})

-- 4.8 添加一个键位绑定按钮
local KeybindButton = MainWindow:AddButton({
    Text = "⌨️ 设置技能快捷键",
    Callback = function()
        print("等待按键输入...")
        MainWindow:Notify({
            Title = "按键设置",
            Text = "请按下你想设置的新按键...",
            Duration = 2
        })
        
        -- 这里可以添加按键捕获逻辑
        -- 例如：UserInputService.InputBegan:Wait() 等
    end
})

-- 5. 添加退出按钮
local ExitButton = MainWindow:AddButton({
    Text = "❌ 关闭设置面板",
    ButtonStyle = "Danger",  -- 危险样式（通常是红色）
    Callback = function()
        print("关闭设置面板")
        MainWindow:Destroy()  -- 销毁窗口
        MainScreenGui:Destroy()  -- 销毁整个UI
    end
})

-- 6. 最后，显示窗口
MainWindow:Show()

-- 7. 可选：在控制台打印创建成功信息
print("Wind UI 设置面板已成功创建！")
print("可用功能：开关选项、滑块、下拉框、按钮、输入框等")
