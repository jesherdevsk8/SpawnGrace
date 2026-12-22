-- Spawn Grace (Protecao ao Nascer) - so cliente.
-- Ao entrar ou renascer o jogador fica invisivel para os zumbis. A contagem de
-- SpawnGrace.Seconds so comeca no primeiro movimento, acao ou ataque (ou depois
-- de MaxWaitMinutes parado). Assim quem le uma janela ao nascer nao morre lendo.
--
-- Invisibilidade local: liga a flag "extra" de invisivel so no jogo do proprio
-- jogador (nao e a trapaca de admin, entao o servidor nao reclama) e tira o
-- jogador do alvo dos zumbis a cada tick. Mesma tecnica do [B42] Safe Spawn.

local MOVE_TILES = 1.0
local HALO_WAIT_EVERY_MS = 20000

local state = nil -- { player, phase = "ready" | "waiting" | "countdown", ... }

local function opt(name, default)
    local o = SandboxVars and SandboxVars.SpawnGrace
    if o and o[name] ~= nil then return o[name] end
    return default
end

local function halo(player, text)
    pcall(function() player:setHaloNote(text) end)
end

-- No MP o personagem so "existe" para o servidor depois que a conexao termina.
local function ready(player)
    if getSpecificPlayer(0) ~= player then return false end
    return not isClient() or getPlayerByOnlineID(player:getOnlineID()) == player
end

local function alreadyInvisible(player)
    if player:isCheatSet(CheatType.INVISIBLE) then return true end -- admin invisivel
    return isClient() and player:isExtraInfoFlagSet(CheatType.INVISIBLE)
end

local function applyOverlay(s)
    local player = s.player
    if isClient() and not player:isExtraInfoFlagSet(CheatType.INVISIBLE) then
        player:setExtraInfoFlag(CheatType.INVISIBLE, true)
        s.borrowed = true
    end
    pcall(function() player:setAlpha(0, 0.5) end)
    local cell = player:getCell()
    local zombies = cell and cell:getZombieList()
    if not zombies then return end
    for i = 0, zombies:size() - 1 do
        local z = zombies:get(i)
        if z and z:getTarget() == player then z:setTarget(nil) end
    end
end

local function release(s)
    if s.borrowed then
        pcall(function() s.player:setExtraInfoFlag(CheatType.INVISIBLE, false) end)
        s.borrowed = false
    end
    pcall(function() s.player:setAlpha(0, 1.0) end)
end

local function stop(showNote)
    if not state then return end
    release(state)
    if showNote then halo(state.player, getText("IGUI_SpawnGrace_Over")) end
    state = nil
end

-- O jogador "fez algo": andou, entrou num carro, comecou uma acao ou mirou/atacou.
local function acted(s, player)
    local dx, dy = player:getX() - s.x, player:getY() - s.y
    if dx * dx + dy * dy > MOVE_TILES * MOVE_TILES then return true end
    if player:getVehicle() then return true end
    if player:isAiming() then return true end
    local actions = player:getCharacterActions()
    return actions ~= nil and not actions:isEmpty()
end

local function onTick()
    local s = state
    if not s then return end
    local player = s.player
    if player:isDead() then return stop(false) end
    local now = getTimestampMs()

    if s.phase == "ready" then
        if not ready(player) then return end
        if alreadyInvisible(player) then state = nil; return end
        s.phase = "waiting"
        s.x, s.y = player:getX(), player:getY()
        s.since = now
        s.lastHalo = now
        halo(player, getText("IGUI_SpawnGrace_Waiting"))
    end

    applyOverlay(s)

    if s.phase == "waiting" then
        local maxWait = opt("MaxWaitMinutes", 5) * 60000
        if acted(s, player) or now - s.since >= maxWait then
            s.phase = "countdown"
            s.endMs = now + math.min(opt("Seconds", 5), 8) * 1000
            s.shown = nil
        elseif now - s.lastHalo >= HALO_WAIT_EVERY_MS then
            s.lastHalo = now
            halo(player, getText("IGUI_SpawnGrace_Waiting"))
        end
        return
    end

    -- countdown
    if now >= s.endMs then return stop(true) end
    local left = math.ceil((s.endMs - now) / 1000)
    if left ~= s.shown then
        s.shown = left
        halo(player, getText("IGUI_SpawnGrace_Countdown", left))
    end
end

-- Entrada no servidor e renascimento criam o personagem de novo.
local function onCreatePlayer(playerIndex, player)
    if playerIndex ~= 0 or isServer() then return end
    stop(false)
    if not opt("Enabled", true) then return end
    state = { player = player, phase = "ready" }
end

local function onPlayerDeath(player)
    if state and state.player == player then stop(false) end
end

Events.OnCreatePlayer.Add(onCreatePlayer)
Events.OnPlayerDeath.Add(onPlayerDeath)
Events.OnDisconnect.Add(function() stop(false) end)
Events.OnTick.Add(onTick)
