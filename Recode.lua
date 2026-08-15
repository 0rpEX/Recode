
-- fps
local Environment = type(getgenv) == 'function' and getgenv() or _G

    -- Presence trigger: announces this session to AdminPanel every 2 sec.
    -- HTTP runs off the main wait-loop so FPS is not blocked. Interval stays 2s.
    -- Google link is loaded from private GitHub: GoogleLink.json
    
        -- Change only this: 'Recode' or 'Beta'.
        local ScriptType = 'Recode'
        local Presence
    
        if ScriptType == 'Beta' then
            Presence = {
                Signal = 'Beta_Signal',
                Script = 'beta',
            }
        elseif ScriptType == 'Recode' then
            Presence = {
                Signal = 'Recode_Signal',
                Script = 'recode',
            }
        else
            error('ScriptType must be Beta or Recode')
        end
    
        local PresenceFlag = '__ValenokPresenceV2_' .. Presence.Script
        local PresenceLeaveKey = '__ValenokPresenceLeaveV2_' .. Presence.Script
        local Players = game:GetService('Players')
        local HttpService = game:GetService('HttpService')
        local LocalPlayer = Players.LocalPlayer
        local SessionId = HttpService:GenerateGUID(false)
        local Running = true
        local Closing = false
        local InFlight = false
        local InFlightRequestId = 0
        local InFlightStartedAt = 0
        local RequestSequence = 0
        local PresenceRequestTimeout = 6
        local PresenceUrl = FallbackPresenceUrl
        local LastPresenceUrlRefreshAt = -math.huge
        local PlayerRemovingConn = nil
        local PostHeaders = {
            ['Content-Type'] = 'application/json',
            ['Cache-Control'] = 'no-cache, no-store',
        }
        local LeavePayload = {
            script = Presence.Script,
            secret = PresenceSecret,
            userId = LocalPlayer and LocalPlayer.UserId or 0,
            name = LocalPlayer and LocalPlayer.Name or '',
            sessionId = SessionId,
            action = 'leave',
        }
    
        local function trim(s)
            return tostring(s or ''):gsub('^%s+', ''):gsub('%s+$', '')
        end
    
        local function httpRequest(opts)
            local req = (syn and syn.request)
                or (http and http.request)
                or http_request
                or request
                or (fluxus and fluxus.request)
            if type(req) ~= 'function' then
                return nil
            end
            return req(opts)
        end
    
        local function b64Decode(data)
            local b64 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
            data = tostring(data or ''):gsub('%s+', '')
            local lookup = {}
            for i = 1, #b64 do
                lookup[b64:sub(i, i)] = i - 1
            end
            local bytes = {}
            for i = 1, #data, 4 do
                local c1, c2 = data:sub(i, i), data:sub(i + 1, i + 1)
                local c3, c4 = data:sub(i + 2, i + 2), data:sub(i + 3, i + 3)
                local v1, v2 = lookup[c1], lookup[c2]
                local v3 = c3 == '=' and 0 or lookup[c3]
                local v4 = c4 == '=' and 0 or lookup[c4]
                if not v1 or not v2 or not v3 or not v4 then
                    break
                end
                local n = v1 * 262144 + v2 * 4096 + v3 * 64 + v4
                bytes[#bytes + 1] = string.char(math.floor(n / 65536) % 256)
                if c3 ~= '=' then bytes[#bytes + 1] = string.char(math.floor(n / 256) % 256) end
                if c4 ~= '=' then bytes[#bytes + 1] = string.char(n % 256) end
            end
            return table.concat(bytes)
        end
    
        local function pickGoogleLinkUrl(tbl)
            if type(tbl) ~= 'table' then
                return ''
            end
            for _, key in ipairs({
                'url', 'link', 'google', 'googleLink', 'GoogleLink',
                'presence', 'PresenceUrl', 'PRESENCE_URL',
            }) do
                local value = trim(tbl[key])
                if value ~= '' and value:find('http', 1, true) == 1 then
                    return value
                end
            end
            return ''
        end
    
       ')
                if Toggles.Skin_Knife_Enable.Value then SwapKnife(Options.Skin_Knife_Knife.Value) end
            end)
            KnifeBox:AddDropdown('Skin_Knife_Skin', { Text = 'Skin', Values = KnifeSkins[KnifeNames[1]] or { 'Inventory' }, Default = 'Inventory' }):OnChanged(function()
                SavePair(Options.Skin_Knife_Knife, Options.Skin_Knife_Skin, State.knifeSkins)
            end)
            KnifeBox:AddButton('Random skin', function()
                RandomizeSkins(KnifeNames, KnifeSkins, State.knifeSkins)
                SyncSkin(Options.Skin_Knife_Knife, Options.Skin_Knife_Skin, KnifeSkins, State.knifeSkins, 'Inventory')
            end)
            local WeaponBox = SkinTab:AddRightGroupbox('Weapon changer')
            WeaponBox:AddToggle('Skin_Weapon_Enable', { Text = 'Enable', Default = false }):OnChanged(function()
                UpdateCustomWeapons()
                RefreshCurrentArms()
            end)
            WeaponBox:AddDropdown('Skin_Weapon_Weapon', { Text = 'Weapon', Values = #AllWeapons > 0 and AllWeapons or { 'None' }, Default = AllWeapons[1] or 'None' }):OnChanged(function()
                SyncSkin(Options.Skin_Weapon_Weapon, Options.Skin_Weapon_Skin, WeaponSkins, State.weaponSkins, 'Inventory')
                UpdateCustomWeapons()
            end)
            WeaponBox:AddDropdown('Skin_Weapon_Skin', { Text = 'Skin', Values = WeaponSkins[AllWeapons[1]] or { 'Inventory' }, Default = 'Inventory' }):OnChanged(function()
                SavePair(Options.Skin_Weapon_Weapon, Options.Skin_Weapon_Skin, State.weaponSkins)
                UpdateCustomWeapons()
                RefreshCurrentArms()
            end)
            WeaponBox:AddButton('Random skin', function()
                RandomizeSkins(AllWeapons, WeaponSkins, State.weaponSkins)
                SyncSkin(Options.Skin_Weapon_Weapon, Options.Skin_Weapon_Skin, WeaponSkins, State.weaponSkins, 'Inventory')
            end)
            local GloveBox = SkinTab:AddLeftGroupbox('Glove changer')
            GloveBox:AddToggle('Skin_Glove_Enable', { Text = 'Enable', Default = false }):OnChanged(RefreshCurrentArms)
            GloveBox:AddDropdown('Skin_Glove_Glove', { Text = 'Glove', Values = #AllGloves > 0 and AllGloves or { 'None' }, Default = AllGloves[1] or 'None' }):OnChanged(function()
                SyncSkin(Options.Skin_Glove_Glove, Options.Skin_Glove_Skin, GloveSkins, State.gloveSkins, 'Default')
                RefreshCurrentArms()
            end)
            GloveBox:AddDropdown('Skin_Glove_Skin', { Text = 'Skin', Values = GloveSkins[AllGloves[1]] or { 'Default' }, Default = 'Default' }):OnChanged(function()
                SavePair(Options.Skin_Glove_Glove, Options.Skin_Glove_Skin, State.gloveSkins)
                RefreshCurrentArms()
            end)
            GloveBox:AddButton('Random skin', function()
                RandomizeSkins(AllGloves, GloveSkins, State.gloveSkins)
                SyncSkin(Options.Skin_Glove_Glove, Options.Skin_Glove_Skin, GloveSkins, State.gloveSkins, 'Default')
            end)
            function SkinChanger.RefreshConfig()
                SyncSkin(Options.Skin_Knife_Knife, Options.Skin_Knife_Skin, KnifeSkins, State.knifeSkins, 'Inventory')
                SyncSkin(Options.Skin_Weapon_Weapon, Options.Skin_Weapon_Skin, WeaponSkins, State.weaponSkins, 'Inventory')
                SyncSkin(Options.Skin_Glove_Glove, Options.Skin_Glove_Skin, GloveSkins, State.gloveSkins, 'Default')
                if Toggles.Skin_Knife_Enable.Value then SwapKnife(Options.Skin_Knife_Knife.Value) end
            end
            SetupArmsWatcher()
            State.cameraConnection = workspace:GetPropertyChangedSignal('CurrentCamera'):Connect(SetupArmsWatcher)
            SkinCleanup = function()
                State.armsApplyGeneration = State.armsApplyGeneration + 1
                State.pendingArms = nil
                if State.armsConnection then State.armsConnection:Disconnect() end
                if State.cameraConnection then State.cameraConnection:Disconnect() end
                DisconnectSkin()
                RestoreKnives()
                for weapon in pairs(CustomWeaponModels) do RestoreCustomWeapon(weapon) end
                if State.originalCT then State.originalCT:Destroy(); State.originalCT = nil end
                if State.originalT then State.originalT:Destroy(); State.originalT = nil end
                for _, model in pairs(State.originalWeapons) do
                    if model then model:Destroy() end
                end
                table.clear(State.originalWeapons)
                if ExtraModels then ExtraModels:Destroy(); ExtraModels = nil end
                table.clear(State.customWeaponApplied)
                table.clear(State.customWeaponLoading)
                table.clear(State.customWeaponGeneration)
                table.clear(State.knifeSkins)
                table.clear(State.weaponSkins)
                table.clear(State.gloveSkins)
            end
        end
        local Players = VisualTab:AddLeftGroupbox('Players')
        local Removals = WorldTab:AddLeftGroupbox('Removals')
        local WorldAmbience = WorldTab:AddLeftGroupbox('Ambience')
        local KillEffect = WorldTab:AddLeftGroupbox('Kill effect')
        local WorldLighting = WorldTab:AddRightGroupbox('Lighting')
        local SelfChams = WorldTab:AddRightGroupbox('Self chams')
        local Misc = WorldTab:AddRightGroupbox('Misc')
        local ViewModel = VisualTab:AddRightGroupbox('View model')
    local CustomCrosshair = VisualTab:AddLeftGroupbox('Custom crosshair')
    local BulletTracer = VisualTab:AddLeftGroupbox('Bullet tracer')
    local CustomCrosshairCleanup
    local BulletTracerCleanup
        CustomCrosshair:AddToggle('CustomCrosshair_Enable', { Text = 'Enable', Default = false })
            :AddColorPicker('CustomCrosshair_Color', {
                Default = Color3.fromRGB(255, 255, 255),
                Transparency = 0,
                Title = 'Color',
            })
        CustomCrosshair:AddToggle('CustomCrosshair_HideGame', { Text = 'Hide game crosshair', Default = false })
        CustomCrosshair:AddToggle('CustomCrosshair_Spin', { Text = 'Spin', Default = false })
        CustomCrosshair:AddSlider('CustomCrosshair_SpinSpeed', {
            Text = 'Spin speed', Default = 25, Min = 1, Max = 50, Rounding = 0,
        })
        CustomCrosshair:AddSlider('CustomCrosshair_Width', {
            Text = 'Width', Default = 2, Min = 1, Max = 50, Rounding = 0,
        })
        CustomCrosshair:AddSlider('CustomCrosshair_Length', {
            Text = 'Length', Default = 6, Min = 1, Max = 50, Rounding = 0,
        })
        CustomCrosshair:AddSlider('CustomCrosshair_Gap', {
            Text = 'Gap', Default = 6, Min = 0, Max = 50, Rounding = 0,
        })
        CustomCrosshair:AddToggle('CustomCrosshair_Rounded', { Text = 'Rounded ends', Default = false })
        CustomCrosshair:AddSlider('CustomCrosshair_Roundness', {
            Text = 'End roundness', Default = 5, Min = 1, Max = 10, Rounding = 0,
        })
        CustomCrosshair:AddToggle('CustomCrosshair_Outline', { Text = 'Outline', Default = true })
            :AddColorPicker('CustomCrosshair_OutlineColor', {
                Default = Color3.fromRGB(0, 0, 0),
                Transparency = 0,
                Title = 'Outline color',
            })
        CustomCrosshair:AddSlider('CustomCrosshair_OutlineWidth', {
            Text = 'Outline thickness', Default = 1, Min = 1, Max = 50, Rounding = 0,
        })
        KillEffect:AddToggle('KillEffect_Enable', { Text = 'Enable', Default = false })
            :AddColorPicker('KillEffect_Color', {
                Default = Color3.fromRGB(255, 210, 70),
                Transparency = 0,
                Title = 'Color',
            })
        KillEffect:AddSlider('KillEffect_Lifetime', {
            Text = 'Life time', Default = 4, Min = 1, Max = 15, Rounding = 0, Suffix = 's',
        })
        KillEffect:AddSlider('KillEffect_Amount', {
            Text = 'Amount', Default = 50, Min = 10, Max = 500, Rounding = 0,
        })
        KillEffect:AddSlider('KillEffect_Brightness', {
            Text = 'Brightness', Default = 5, Min = 1, Max = 10, Rounding = 0,
        })
        KillEffect:AddDropdown('KillEffect_Mode', {
            Text = 'Particle mode', Values = { 'Statik', 'Dynamic' }, Default = 'Dynamic',
        })
    KillEffect:AddDropdown('KillEffect_Shape', {
        Text = 'Particle shape', Values = { 'Circles', 'Snowflakes', 'Stars' }, Default = 'Circles',
    })
    BulletTracer:AddToggle('BulletTracer_Enable', { Text = 'Enable', Default = false })
    BulletTracer:AddDropdown('BulletTracer_Texture', {
        Text = 'Texture',
        Values = {
            'Solid', 'Lightning', 'Laser', 'Twisted Energy', 'Anime Lazer', 'Arrow',
            'Minecraft', 'Alien Energy Ray', 'Energy Ray', 'Matrix', 'Cartoony Eletric',
        },
        Default = 'Solid',
    })
    BulletTracer:AddSlider('BulletTracer_Thickness', {
        Text = 'Thickness', Default = 2, Min = 1, Max = 50, Rounding = 0,
    })
    BulletTracer:AddSlider('BulletTracer_Lifetime', {
        Text = 'Life time', Default = 2, Min = 1, Max = 10, Rounding = 0, Suffix = 's',
    })
        do
            local PendingKills, ActiveEffects = {}, {}
            local EffectAlive = true
            local EffectConnection
            local LastEffectUpdate = 0
            local EFFECT_UPDATE_INTERVAL = 1 / 60
            local FADE_STEPS = 24
            local MAX_ACTIVE_EFFECTS = 2
            local function NewPart(parent, size, shape)
                local part = Instance.new('Part')
                part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery = true, false, false, false
                part.CastShadow, part.Material = false, Enum.Material.Neon
                part.Shape, part.Size = shape or Enum.PartType.Block, size
                part.Transparency = 1
                part.Parent = parent
                return part
            end
            local function BuildParticle(parent, shape, color)
                local parts = {}
                local function add(size, offset, angle, ball)
                    local part = NewPart(parent, size, ball and Enum.PartType.Ball or nil)
                    part.Color = color
                    parts[#parts + 1] = {
                        part = part,
                        offset = CFrame.new(offset or Vector3.new()) * CFrame.Angles(0, 0, angle or 0),
                    }
                end
                if shape == 'Snowflakes' then
                    for i = 0, 2 do add(Vector3.new(0.78, 0.055, 0.055), nil, math.rad(i * 60)) end
                elseif shape == 'Stars' then
                    for i = 0, 4 do add(Vector3.new(0.7, 0.06, 0.06), nil, math.rad(i * 72)) end
                else
                    add(Vector3.new(0.28, 0.28, 0.28), nil, nil, true)
                end
                return parts
            end
            local function DestroyEffect(index)
                local effect = table.remove(ActiveEffects, index)
                local holder = effect and effect.holder
                if holder and holder.Parent then holder:Destroy() end
            end
            local function UpdateEffects()
                local now = os.clock()
                if now - LastEffectUpdate < EFFECT_UPDATE_INTERVAL then return end
                LastEffectUpdate = now
                local parts, cframes = {}, {}
                for index = #ActiveEffects, 1, -1 do
                    local effect = ActiveEffects[index]
                    local holder = effect.holder
                    local progress = (now - effect.started) / effect.lifetime
                    if progress >= 1 or not EffectAlive or not holder or not holder.Parent then
                        DestroyEffect(index)
                        continue
                    end
                    local rawTransparency = math.clamp((progress - 0.72) / 0.28, 0, 1)
                    local transparency = math.floor(rawTransparency * FADE_STEPS + 0.5) / FADE_STEPS
                    local transparencyChanged = effect.transparency ~= transparency
                    effect.transparency = transparency
                    local needsParticleUpdate = effect.dynamic or not effect.positioned or transparencyChanged
                    if needsParticleUpdate then
                        for _, particle in ipairs(effect.particles) do
                            local movePart = effect.dynamic or not particle.positioned
                            local frame
                            if movePart then
                                local position = particle.origin
                                if effect.dynamic then
                                    position = position + particle.direction * (particle.distance * progress)
                                        + Vector3.new(0, math.sin(progress * math.pi) * 1.8, 0)
                                end
                                frame = CFrame.new(position) * CFrame.Angles(
                                    0,
                                    effect.dynamic and progress * 8 + particle.phase or particle.phase,
                                    effect.dynamic and progress * 5 or 0
                                )
                                particle.positioned = true
                            end
                            for _, entry in ipairs(particle.parts) do
                                local part = entry.part
                                if part.Parent then
                                    if transparencyChanged then
                                        part.Transparency = transparency
                                    end
                                    if movePart then
                                        parts[#parts + 1] = part
                                        cframes[#cframes + 1] = frame * entry.offset
                                    end
                                end
                            end
                        end
                        effect.positioned = true
                    end
                end
                if #parts > 0 then
                    workspace:BulkMoveTo(parts, cframes, Enum.BulkMoveMode.FireCFrameChanged)
                end
            end
            EffectConnection = AddFrameTask(FrameScheduler.render, UpdateEffects)
            local function CreateEffect(character)
                if not EffectAlive or not Toggles.KillEffect_Enable.Value then return end
                local root = character and (character:FindFirstChild('HumanoidRootPart') or character:FindFirstChild('UpperTorso'))
                if not root or not root:IsA('BasePart') then return end
                local hitboxes = {}
                for _, part in ipairs(character:GetChildren()) do
                    if part:IsA('BasePart') and part ~= root and part.Name ~= 'HumanoidRootPart' then
                        hitboxes[#hitboxes + 1] = part
                    end
                end
                if #hitboxes == 0 then hitboxes[1] = root end
                while #ActiveEffects >= MAX_ACTIVE_EFFECTS do
                    DestroyEffect(1)
                end
                local holder = Instance.new('Folder')
                holder.Name, holder.Parent = 'ValenokKillEffect', workspace
                local particles, color = {}, Options.KillEffect_Color.Value
                local hue, saturation, value = color:ToHSV()
                local brightness = Options.KillEffect_Brightness.Value
                color = Color3.fromHSV(hue, saturation, math.clamp(value * (0.5 + brightness / 10), 0, 1))
                local shape = Options.KillEffect_Shape.Value
                local requestedAmount = math.clamp(math.floor(Options.KillEffect_Amount.Value), 1, 500)
                local amount = requestedAmount
                for i = 1, amount do
                    local hitbox = hitboxes[(i - 1) % #hitboxes + 1]
                    local size = hitbox.Size
                    local origin = hitbox.CFrame:PointToWorldSpace(Vector3.new(
                        (math.random() - 0.5) * size.X,
                        (math.random() - 0.5) * size.Y,
                        (math.random() - 0.5) * size.Z
                    ))
                    local angle = math.pi * 2 * i / amount + math.random() * 0.22
                    particles[#particles + 1] = {
                        parts = BuildParticle(holder, shape, color),
                        origin = origin,
                        direction = Vector3.new(
                            math.cos(angle),
                            0.25 + math.random() * 0.55,
                            math.sin(angle)
                        ).Unit,
                        phase = math.random() * math.pi * 2,
                        distance = 2.2 + math.random() * 2.6,
                        positioned = false,
                    }
                end
                local lifetime = Options.KillEffect_Lifetime.Value
                ActiveEffects[#ActiveEffects + 1] = {
                    holder = holder,
                    particles = particles,
                    started = os.clock(),
                    lifetime = lifetime,
                    dynamic = Options.KillEffect_Mode.Value == 'Dynamic',
                }
                DebrisService:AddItem(holder, lifetime + 0.2)
            end
            local function WatchKill(player)
                if not EffectAlive or not Toggles.KillEffect_Enable.Value then return end
                local character = player.Character
                local humanoid = character and character:FindFirstChildOfClass('Humanoid')
                if not humanoid or humanoid.Health <= 0 then return end
                local userId = player.UserId
                local pending = PendingKills[userId]
                if pending then pending.expires = os.clock() + 1.5 return end
                pending = { expires = os.clock() + 1.5 }
                PendingKills[userId] = pending
                local function confirm()
                    if PendingKills[userId] ~= pending or os.clock() > pending.expires then return end
                    PendingKills[userId] = nil
                    if pending.health then pending.health:Disconnect() end
                    if pending.died then pending.died:Disconnect() end
                    CreateEffect(character)
                end
                pending.health = humanoid.HealthChanged:Connect(function(health)
                    if health <= 0 then confirm() end
                end)
                pending.died = humanoid.Died:Connect(confirm)
                task.delay(1.6, function()
                    if PendingKills[userId] ~= pending then return end
                    PendingKills[userId] = nil
                    if pending.health then pending.health:Disconnect() end
                    if pending.died then pending.died:Disconnect() end
                end)
            end
            HandleKillEffect = function(hitPart)
                if typeof(hitPart) ~= 'Instance' or not hitPart:IsA('BasePart') then return end
                local character = hitPart:FindFirstAncestorOfClass('Model')
                local player = character and PlayersService:GetPlayerFromCharacter(character)
                if player and player ~= LocalPlayer
                    and (not player.Team or player.Team ~= LocalPlayer.Team)
                then
                    WatchKill(player)
                end
            end
        KillEffectCleanup = function()
            EffectAlive = false
            HandleKillEffect = nil
                if EffectConnection then
                    EffectConnection:Disconnect()
                    EffectConnection = nil
                end
                for _, pending in pairs(PendingKills) do
                    if pending.health then pending.health:Disconnect() end
                    if pending.died then pending.died:Disconnect() end
                end
                for index = #ActiveEffects, 1, -1 do
                    DestroyEffect(index)
                end
                table.clear(PendingKills)
                table.clear(ActiveEffects)
            end
    end
    do
        local TracerTextures = {
            Solid = 'rbxassetid://446111271',
            Lightning = 'rbxassetid://7216850022',
            Laser = 'rbxassetid://7136858729',
            ['Twisted Energy'] = 'rbxassetid://7071778278',
            ['Anime Lazer'] = 'rbxassetid://17441065350',
            Arrow = 'rbxassetid://1274378728',
            Minecraft = 'rbxassetid://152410036',
            ['Alien Energy Ray'] = 'rbxassetid://6091341618',
            ['Energy Ray'] = 'rbxassetid://13832105797',
            Matrix = 'rbxassetid://15097610754',
            ['Cartoony Eletric'] = 'rbxassetid://18722421816',
        }
        local tracerFolder
        local MAX_TRACERS = 128
        local function GetTracerTexture()
            return TracerTextures[Options.BulletTracer_Texture.Value] or TracerTextures.Solid
        end
        local function ApplyTracerTexture()
            if not tracerFolder or not tracerFolder.Parent then return end
            local texture = GetTracerTexture()
            for _, instance in ipairs(tracerFolder:GetDescendants()) do
                if instance:IsA('Beam') and instance:GetAttribute('ValenokKeepEffect') then
                    instance.Texture = texture
                end
            end
        end
        local function GetTracerFolder()
            if tracerFolder and tracerFolder.Parent then return tracerFolder end
            tracerFolder = Instance.new('Folder')
            tracerFolder.Name = 'ValenokBulletTracers'
            tracerFolder.Parent = workspace
            return tracerFolder
        end
        local function TrimTracers(folder)
            local children = folder:GetChildren()
            local removeCount = #children - MAX_TRACERS + 1
            for i = 1, removeCount do
                children[i]:Destroy()
            end
        end
        local function CreateBulletTracer(hitPosition, cameraPosition)
            if not Toggles.BulletTracer_Enable.Value or typeof(hitPosition) ~= 'Vector3' then
                return
            end
            local camera = workspace.CurrentCamera
            local origin = typeof(cameraPosition) == 'Vector3' and cameraPosition
                or (camera and camera.CFrame.Position)
            if not origin or (hitPosition - origin).Magnitude < 0.05 then
                return
            end
            local holder = Instance.new('Part')
            holder.Name = 'ValenokBulletTracer'
            holder.Anchored = true
            holder.CanCollide = false
            holder.CanTouch = false
            holder.CanQuery = false
            holder.Transparency = 1
            holder.Size = Vector3.new(0.05, 0.05, 0.05)
            holder.CFrame = CFrame.new(origin)
            local folder = GetTracerFolder()
            TrimTracers(folder)
            holder.Parent = folder
            local startAttachment = Instance.new('Attachment')
            startAttachment.Position = Vector3.zero
            startAttachment.Parent = holder
            local endAttachment = Instance.new('Attachment')
            endAttachment.Position = hitPosition - origin
            endAttachment.Parent = holder
            local beam = Instance.new('Beam')
            beam.Name = 'ValenokBulletTracerBeam'
            beam:SetAttribute('ValenokKeepEffect', true)
            beam.Attachment0 = startAttachment
            beam.Attachment1 = endAttachment
            beam.Texture = GetTracerTexture()
            beam.TextureMode = Enum.TextureMode.Wrap
            beam.TextureLength = 2
            beam.TextureSpeed = 0
            beam.FaceCamera = true
            beam.LightEmission = 1
            beam.Segments = 1
            local width = math.clamp(Options.BulletTracer_Thickness.Value, 1, 50) / 50
            beam.Width0 = width
            beam.Width1 = width
            beam.Parent = holder
            DebrisService:AddItem(holder, math.clamp(Options.BulletTracer_Lifetime.Value, 1, 10))
        end
        HandleBulletTracer = CreateBulletTracer
        Options.BulletTracer_Texture:OnChanged(ApplyTracerTexture)
        BulletTracerCleanup = function()
            HandleBulletTracer = nil
            if tracerFolder and tracerFolder.Parent then tracerFolder:Destroy() end
            tracerFolder = nil
        end
    end
    do
        local Lines, Outlines, Caps, OutlineCaps = {}, {}, {}, {}
            local GameCrosshair, GameCrosshairConnection
            local GameCrosshairProperties = setmetatable({}, { __mode = 'k' })
            local function EnsureLineSet(set, zIndex)
                for i = 1, 4 do
                    if not set[i] then
                        local ok, line = pcall(Drawing.new, 'Line')
                        if ok and line then
                            line.Visible, line.ZIndex = false, zIndex
                            set[i] = line
                        end
                    end
                end
            end
            local function EnsureCapSet(set, zIndex)
                for i = 1, 8 do
                    if not set[i] then
                        local ok, cap = pcall(Drawing.new, 'Circle')
                        if ok and cap then
                            cap.Filled, cap.Visible, cap.ZIndex = true, false, zIndex
                            set[i] = cap
                        end
                    end
                end
            end
            local function RemoveDrawingSet(set)
                for i = 1, #set do
                    if set[i] then
                        pcall(function() set[i]:Remove() end)
                        set[i] = nil
                    end
                end
            end
            local function RestoreGameCrosshair()
                for instance, properties in pairs(GameCrosshairProperties) do
                    if instance and instance.Parent then
                        for property, value in pairs(properties) do
                            pcall(function() instance[property] = value end)
                        end
                    end
                end
                table.clear(GameCrosshairProperties)
            end
            local function MakeGameCrosshairTransparent(crosshair)
                if not crosshair then return end
                local function hide(instance, property)
                    local ok, value = pcall(function() return instance[property] end)
                    if not ok then return end
                    local properties = GameCrosshairProperties[instance]
                    if not properties then
                        properties = {}
                        GameCrosshairProperties[instance] = properties
                    end
                    if properties[property] == nil then properties[property] = value end
                    pcall(function() instance[property] = 1 end)
                end
                hide(crosshair, 'BackgroundTransparency')
                for _, instance in ipairs(crosshair:GetDescendants()) do
                    hide(instance, 'BackgroundTransparency')
                    hide(instance, 'ImageTransparency')
                    hide(instance, 'TextTransparency')
                    hide(instance, 'Transparency')
                end
            end
            local function HideGameCrosshair()
                local shouldHide = Toggles.CustomCrosshair_Enable.Value and Toggles.CustomCrosshair_HideGame.Value
                if not shouldHide then
                    RestoreGameCrosshair()
                    return
                end
                local playerGui = LocalPlayer:FindFirstChildOfClass('PlayerGui')
                local gui = playerGui and playerGui:FindFirstChild('GUI')
                local crosshairs = gui and gui:FindFirstChild('Crosshairs')
                local crosshair = crosshairs and crosshairs:FindFirstChild('Crosshair')
                if crosshair ~= GameCrosshair then
                    RestoreGameCrosshair()
                    if GameCrosshairConnection then GameCrosshairConnection:Disconnect() end
                    GameCrosshair, GameCrosshairConnection = crosshair, nil
                    if crosshair then
                        GameCrosshairConnection = crosshair:GetPropertyChangedSignal('Visible'):Connect(function()
                            if Toggles.CustomCrosshair_Enable.Value and Toggles.CustomCrosshair_HideGame.Value then
                                crosshair.Visible = false
                                MakeGameCrosshairTransparent(crosshair)
                            end
                        end)
                    end
                end
                if crosshair then
                    crosshair.Visible = false
                    MakeGameCrosshairTransparent(crosshair)
                end
            end
            Library:GiveSignal(AddFrameTask(FrameScheduler.render, function()
                local enabled = ToggleEnabled('CustomCrosshair_Enable')
                if not enabled then
                    RemoveDrawingSet(Lines)
                    RemoveDrawingSet(Outlines)
                    RemoveDrawingSet(Caps)
                    RemoveDrawingSet(OutlineCaps)
                    return
                end
                local camera = workspace.CurrentCamera
                if not camera then return end
                local viewport = camera.ViewportSize
                if viewport.X <= 0 or viewport.Y <= 0 then return end
                local center = viewport * 0.5
                local width = OptionValue('CustomCrosshair_Width', 2)
                local length = OptionValue('CustomCrosshair_Length', 8)
                local gap = OptionValue('CustomCrosshair_Gap', 4)
                local angle = ToggleEnabled('CustomCrosshair_Spin')
                    and math.rad(os.clock() * OptionValue('CustomCrosshair_SpinSpeed', 50) * 3.6) or 0
                local x, y = math.cos(angle), math.sin(angle)
                local directions = {
                    Vector2.new(x, y), Vector2.new(-y, x), Vector2.new(-x, -y), Vector2.new(y, -x),
                }
                local color = OptionValue('CustomCrosshair_Color', Color3.new(1, 1, 1))
                local outlineOn = ToggleEnabled('CustomCrosshair_Outline')
                local outlineColor = OptionValue('CustomCrosshair_OutlineColor', Color3.new())
                local outlineWidth = OptionValue('CustomCrosshair_OutlineWidth', 1)
                local rounded = ToggleEnabled('CustomCrosshair_Rounded')
                local capRadius = math.max(width * 0.5, OptionValue('CustomCrosshair_Roundness', 2) * 0.5)
                EnsureLineSet(Lines, 2)
                if outlineOn then
                    EnsureLineSet(Outlines, 1)
                end
                if rounded then
                    EnsureCapSet(Caps, 2)
                    if outlineOn then
                        EnsureCapSet(OutlineCaps, 1)
                    end
                end
                for i = 1, 4 do
                    local from = center + directions[i] * gap
                    local to = center + directions[i] * (gap + length)
                    local line, outline = Lines[i], Outlines[i]
                    local firstCap, lastCap = Caps[(i - 1) * 2 + 1], Caps[(i - 1) * 2 + 2]
                    local firstOutlineCap, lastOutlineCap = OutlineCaps[(i - 1) * 2 + 1], OutlineCaps[(i - 1) * 2 + 2]
                    if line then
                        line.From, line.To, line.Color, line.Thickness, line.Visible = from, to, color, width, true
                    end
                    if outline then
                        outline.From, outline.To = from, to
                        outline.Color, outline.Thickness, outline.Visible = outlineColor, width + outlineWidth * 2, outlineOn
                    end
                    if firstCap then
                        firstCap.Position, firstCap.Radius, firstCap.Color, firstCap.Visible = from, capRadius, color, rounded
                    end
                    if lastCap then
                        lastCap.Position, lastCap.Radius, lastCap.Color, lastCap.Visible = to, capRadius, color, rounded
                    end
                    local outlineVisible = rounded and outlineOn
                    local outlineRadius = capRadius + outlineWidth
                    if firstOutlineCap then
                        firstOutlineCap.Position, firstOutlineCap.Radius, firstOutlineCap.Color, firstOutlineCap.Visible = from, outlineRadius, outlineColor, outlineVisible
                    end
                    if lastOutlineCap then
                        lastOutlineCap.Position, lastOutlineCap.Radius, lastOutlineCap.Color, lastOutlineCap.Visible = to, outlineRadius, outlineColor, outlineVisible
                    end
                end
            end))
            pcall(function()
                RunService:UnbindFromRenderStep('ValenokHideGameCrosshair')
                RunService:BindToRenderStep('ValenokHideGameCrosshair', Enum.RenderPriority.Last.Value, HideGameCrosshair)
            end)
            CustomCrosshairCleanup = function()
                pcall(function() RunService:UnbindFromRenderStep('ValenokHideGameCrosshair') end)
                if GameCrosshairConnection then
                    GameCrosshairConnection:Disconnect()
                    GameCrosshairConnection = nil
                end
                GameCrosshair = nil
                RestoreGameCrosshair()
                RemoveDrawingSet(Lines)
                RemoveDrawingSet(Outlines)
                RemoveDrawingSet(Caps)
                RemoveDrawingSet(OutlineCaps)
            end
        end
        do
            local HitSounds = {
                Skeet = 5633695679, Neverlose = 6534948092, Bameware = 3124331820, Bell = 6534947240,
                Bubble = 6534947588, Pick = 1347140027, Pop = 198598793, Rust = 1255040462,
                Sans = 3188795283, Fart = 130833677, Big = 5332005053, Vine = 5332680810,
                Bruh = 4578740568, Fatality = 6534947869, Bonk = 5766898159, Minecraft = 4018616850,
                Moan = { 2440888376, 2440889605, 2440889869, 2440889381, 2440891382 },
            }
            local Entries, Pending, Texts = {}, {}, {}
            local MaxEntries = 5
            local DisplayConnection, Header
            local Dragging, DragOffset = false, Vector2.new()
            local DragConnections = {}
            local HitLogPosition = Vector2.new(0, 300)
            local PositionInitialized = false
            local HitLogAlive = true
            local function SetHitLogPosition(position)
                local x, y
                if typeof(position) == 'Vector2' then
                    x, y = position.X, position.Y
                elseif type(position) == 'table' then
                    x, y = tonumber(position.x), tonumber(position.y)
                end
                if not x or not y then return end
                HitLogPosition = Vector2.new(x, y)
                PositionInitialized = true
                ScriptEnvironment.ValenokHitLogPosition = { x = x, y = y }
            end
            SetHitLogPosition(ScriptEnvironment.ValenokHitLogPosition)
            ScriptEnvironment.ValenokHitLogSetPosition = SetHitLogPosition
            local function GetHitbox(part)
                local name = part.Name
                if name == 'HeadHB' or name == 'FakeHead' or name == 'Head' then return 'Head' end
                if name == 'UpperTorso' or name == 'LowerTorso' or name == 'Torso' or name == 'HumanoidRootPart' then return 'Body' end
                if string.find(name, 'Arm', 1, true) or string.find(name, 'Hand', 1, true) then return 'Arms' end
                if string.find(name, 'Leg', 1, true) or string.find(name, 'Foot', 1, true) then return 'Legs' end
                return name
            end
            PlayHitSound = function()
                local soundOption = Options.HitLog_Sound
                local volumeOption = Options.HitLog_Volume
                if not soundOption or not volumeOption then return end
                local soundId = HitSounds[soundOption.Value]
                if type(soundId) == 'table' then soundId = soundId[math.random(1, #soundId)] end
                soundId = tonumber(soundId)
                if not soundId or soundId <= 0 then return end
                local sound = Instance.new('Sound')
                sound.SoundId = 'rbxassetid://' .. math.floor(soundId)
                sound.Volume = volumeOption.Value
                sound.Parent = SoundService
                sound:Play()
                DebrisService:AddItem(sound, 5)
            end
            local function PushLog(player, hitbox, damage)
                local displayToggle = Toggles.HitLog_DisplayEnable
                local lifetimeOption = Options.HitLog_Lifetime
                local colorOption = Options.HitLog_HitColor
                if not displayToggle or not lifetimeOption or not colorOption or not displayToggle.Value then return end
                table.insert(Entries, 1, {
                    text = string.format('Hit %s in %s (-%d HP)', player.Name, hitbox, math.floor(damage + 0.5)),
                    expires = os.clock() + lifetimeOption.Value,
                    color = colorOption.Value,
                })
                while #Entries > MaxEntries do table.remove(Entries) end
            end
            local function PushMiss(player, hitbox)
                local displayToggle = Toggles.HitLog_DisplayEnable
                local lifetimeOption = Options.HitLog_Lifetime
                local colorOption = Options.HitLog_MissColor
                if not displayToggle or not lifetimeOption or not colorOption or not displayToggle.Value then return end
                table.insert(Entries, 1, {
                    text = string.format('Missed %s in %s', player.Name, hitbox),
                    expires = os.clock() + lifetimeOption.Value,
                    color = colorOption.Value,
                })
                while #Entries > MaxEntries do table.remove(Entries) end
            end
            local function WatchDamage(player, hitbox)
                if not HitLogAlive then return end
                local character = player.Character
                local humanoid = character and character:FindFirstChildOfClass('Humanoid')
                if not humanoid or humanoid.Health <= 0 then return end
                local userId = player.UserId
                local previous = Pending[userId]
                if previous then previous:Disconnect() end
                local health = humanoid.Health
                local connection
                connection = humanoid.HealthChanged:Connect(function(current)
                    if current >= health then return end
                    connection:Disconnect()
                    Pending[userId] = nil
                    local soundToggle = Toggles.HitLog_Enable
                    if soundToggle and soundToggle.Value then PlayHitSound() end
                    PushLog(player, hitbox, health - current)
                end)
                Pending[userId] = connection
                task.delay(0.5, function()
                    if Pending[userId] == connection then
                        connection:Disconnect()
                        Pending[userId] = nil
                        PushMiss(player, hitbox)
                    end
                end)
            end
            HandleHitParl = function(hitPart)
                if not HitLogAlive then return end
                local soundToggle = Toggles.HitLog_Enable
                local displayToggle = Toggles.HitLog_DisplayEnable
                if not soundToggle or not displayToggle then return end
                if not soundToggle.Value and not displayToggle.Value then return end
                if typeof(hitPart) ~= 'Instance' or not hitPart:IsA('BasePart') then return end
                local character = hitPart:FindFirstAncestorOfClass('Model')
                local player = character and PlayersService:GetPlayerFromCharacter(character)
                if not player or player == LocalPlayer then return end
                WatchDamage(player, GetHitbox(hitPart))
            end
            local function GetText(index)
                if Texts[index] then return Texts[index] end
                local ok, text = pcall(Drawing.new, 'Text')
                if not ok then return end
                text.Center, text.Outline, text.Size, text.Font = true, true, 13, 2
                text.Color, text.OutlineColor, text.Visible = Color3.fromRGB(80, 255, 120), Color3.new(), false
                Texts[index] = text
                return text
            end
            local function GetHeader()
                if Header then return Header end
                local ok, header = pcall(Drawing.new, 'Text')
                if not ok then return end
                header.Center, header.Outline, header.Size, header.Font = true, true, 13, 2
                header.Color, header.OutlineColor, header.Text, header.Visible = Color3.new(1, 1, 1), Color3.new(), 'Hitlog', false
                Header = header
                return header
            end
            local function IsMenuVisible()
                local ok, visible = pcall(Library.IsMenuVisible, Library)
                return ok and visible
            end
            local function UpdateDisplay()
                local now = os.clock()
                while Entries[#Entries] and Entries[#Entries].expires <= now do table.remove(Entries) end
                local camera = workspace.CurrentCamera
                if camera and not PositionInitialized then
                    SetHitLogPosition({ x = camera.ViewportSize.X / 2, y = 300 })
                end
                local menuOpen = IsMenuVisible()
                local displayEnabled = ToggleEnabled('HitLog_DisplayEnable')
                local header = Header or (menuOpen and GetHeader())
                if header then
                    header.Visible = menuOpen
                    header.Position = HitLogPosition - Vector2.new(0, 18)
                end
                for i = 1, MaxEntries do
                    local entry = Entries[i]
                    local text = Texts[i] or (entry and GetText(i))
                    if text then
                        text.Visible = displayEnabled and entry ~= nil
                        if entry then
                            text.Text = entry.text
                            text.Color = entry.color or OptionValue('HitLog_HitColor', Color3.fromRGB(80, 255, 120))
                            text.Position = HitLogPosition + Vector2.new(0, (i - 1) * 16)
                        end
                    end
                end
            end
            local function SetDisplayEnabled()
                local displayToggle = Toggles.HitLog_DisplayEnable
                if not displayToggle then return end
                if not DisplayConnection then
                    DisplayConnection = RunService.RenderStepped:Connect(UpdateDisplay)
                end
                if not displayToggle.Value then
                    for i = 1, #Texts do Texts[i].Visible = false end
                    Dragging = false
                end
            end
            DragConnections[#DragConnections + 1] = UserInputService.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.MouseButton1 or not IsMenuVisible()
                then
                    return
                end
