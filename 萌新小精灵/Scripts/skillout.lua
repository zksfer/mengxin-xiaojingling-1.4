-- 这是一个解除技能互斥的mod

local MUTEX = GameMain:GetMod("skillout");
MUTEX.isMutexRemoved = false;  -- 状态为Mod成员（供外部访问）
local originalMutexData = {};   -- 保存原始互斥数据

-- 切换技能互斥状态的核心函数
function MUTEX:ToggleSkillMutex()
    if not self.isMutexRemoved then
        self:SaveAndRemoveMutex();
        self.isMutexRemoved = true;
    else
        self:RestoreMutex();
        self.isMutexRemoved = false;
    end
end

-- 子函数：保存并解除互斥
function MUTEX:SaveAndRemoveMutex()
    for q,w in pairs(CS.XiaWorld.PracticeMgr.Instance:GetAllGongName()) do
        if w ~= "Gong_LOST" and w ~= "Gong_DaNeng" and w ~= "Gong_YaoShou" then
            originalMutexData[w] = { skills = {}, esoterica = {} };
            for k,v in pairs(PracticeMgr.SkillTree:GetGongTree(w)) do
                local def = PracticeMgr.SkillTree:GetDef(v);
                if def ~= nil then
                    if def.MutexUnit ~= nil then
                        originalMutexData[w].skills[v] = def.MutexUnit;
                        def.MutexUnit = nil;
                    end
                    if def.Esoterica ~= nil then
                        local esoDef = EsotericaMgr:GetEsotericaDef(def.Esoterica);
                        if esoDef.Mutex ~= nil then
                            originalMutexData[w].esoterica[def.Esoterica] = esoDef.Mutex;
                            esoDef.Mutex = nil;
                        end
                    end
                end
            end
        end
    end
end

-- 子函数：恢复原始互斥
function MUTEX:RestoreMutex()
    for w, data in pairs(originalMutexData) do
        for k,v in pairs(PracticeMgr.SkillTree:GetGongTree(w)) do
            local def = PracticeMgr.SkillTree:GetDef(v);
            if def ~= nil then
                if data.skills[v] ~= nil then def.MutexUnit = data.skills[v]; end
                if def.Esoterica ~= nil and data.esoterica[def.Esoterica] ~= nil then
                    EsotericaMgr:GetEsotericaDef(def.Esoterica).Mutex = data.esoterica[def.Esoterica];
                end
            end
        end
    end
    originalMutexData = {};
end