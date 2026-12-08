require('Scripts/lib.lua')


-- 全局变量初始化
local SummonedReincarnators = {}

local MyMod = GameMain:NewMod("MyMod")


-- 物品名称映射表 (根据物品数据.补全，若有遗漏请联系QQ1469794668)
local itemNameMap = {
    -- ================= [材料] =================
    ["Item_LingStone"] = "灵石",
    ["Item_LingStoneBlock"] = "灵石砖",
    ["Item_LingStoneLeftover"] = "灵石角料",
    ["Item_LingCrystal"] = "灵晶",
    ["Item_LingCrystalBlock"] = "灵晶砖",
    ["Item_LingCrystalLeftover"] = "灵晶角料",
    ["Item_Wood"] = "木头",
    ["Item_RoughWoodBlock"] = "木料",
    ["Item_WoodLeftover"] = "木角料",
    ["Item_LingWood"] = "灵木",
    ["Item_LingWoodBlock"] = "灵木料",
    ["Item_LingWoodLeftover"] = "灵木角料",
    ["Item_HardWood"] = "金丝灵木",
    ["Item_HardWoodBlock"] = "金丝木料",
    ["Item_HardWoodLeftover"] = "金丝木角料",
    ["Item_ParasolWood"] = "梧桐神木",
    ["Item_ParasolWoodBlock"] = "梧桐木料",
    ["Item_ParasolWoodLeftover"] = "梧桐木角料",
    ["Item_Stone"] = "石头",
    ["Item_BrownRock"] = "棕石",
    ["Item_BrownRockBlock"] = "棕石砖",
    ["Item_BrownRockLeftover"] = "棕石角料",
    ["Item_GrayRock"] = "灰岩",
    ["Item_GrayRockBlock"] = "灰石砖",
    ["Item_GrayRockLeftover"] = "灰石角料",
    ["Item_Marble"] = "大理石",
    ["Item_MarbleBlock"] = "大理石砖",
    ["Item_MarbleLeftover"] = "大理石角料",
    ["Item_Jade"] = "玉石",
    ["Item_JadeBlock"] = "玉石砖",
    ["Item_JadeLeftover"] = "玉石角料",
    ["Item_SkyStone"] = "天柱石",
    ["Item_SkyStoneBlock"] = "天柱石砖",
    ["Item_SkyStoneLeftover"] = "天柱石角料",
    ["Item_IronBlock"] = "铁锭",
    ["Item_IronRock"] = "铁矿石",
    ["Item_IronRockLeftover"] = "铁矿角料",
    ["Item_DarksteelBlock"] = "玄铁锭",
    ["Item_DarksteelRock"] = "玄铁矿石",
    ["Item_DarksteelRockLeftover"] = "玄铁矿角料",
    ["Item_CopperBlock"] = "火铜锭",
    ["Item_CopperBlock1"] = "火精锭",
    ["Item_CopperRock"] = "火铜矿石",
    ["Item_CopperRockLeftover"] = "火铜矿角料",
    ["Item_SilverBlock"] = "寒晶锭",
    ["Item_SilverBlock1"] = "寒精锭",
    ["Item_SilverRock"] = "寒晶矿石",
    ["Item_SilverRockLeftover"] = "寒晶矿角料",
    ["Item_StarEssence"] = "星髓",
    ["Item_StarEssenceBlock"] = "星髓锭",
    ["Item_StarEssenceLeftover"] = "星髓角料",
    ["Item_Cotton"] = "棉花",
    ["Item_CottonCloth"] = "棉布",
    ["Item_FeiLeather"] = "蜚之皮",
    ["Item_LuShuLeather"] = "鹿蜀之皮",
    ["Item_YaoLeather"] = "妖化的兽皮",
    ["Item_YaoLeather1"] = "妖兽的韧皮",
    ["Item_BearLeather"] = "熊皮",
    ["Item_RabbitLeather"] = "兔皮",
    ["Item_BoarLeather"] = "野猪皮",
    ["Item_WolfLeather"] = "狼皮",
    ["Item_BlackCloth"] = "黑色布料",
    ["Item_BlueCloth"] = "蓝色布料",
    ["Item_PurpleCloth"] = "紫色布料",
    ["Item_RedCloth"] = "红色布料",
    ["Item_WhiteCloth"] = "白色布料",
    ["Item_YellowCloth"] = "黄色布料",
    ["Item_Shit"] = "粪便",
    ["Item_DragonShit"] = "天龙砂",
    ["Item_ExtremeJade"] = "千棱神玉",
    ["Item_StoneEssence"] = "石髓",

    -- ================= [食物] =================
    ["Item_Cake"] = "面饼",
    ["Item_Jerky"] = "肉干",
    ["Item_PreservedFruit"] = "李氏龙涎果脯",
    ["Item_Yao_BoarMeat"] = "猪妖的精肉",
    ["Item_HomeFood"] = "家常菜",
    ["Item_DeliciousFood"] = "佳肴",
    ["Item_DelicacyFood"] = "珍馐美食",
    ["Item_HorribleMeal"] = "搞砸的饭菜",
    ["Item_Flour"] = "面粉",
    ["Item_Pear"] = "梨",
    ["Item_Mushroom"] = "香菇",
    ["Item_Lotusroot"] = "莲藕",
    ["Item_Fruit"] = "龙涎果",
    ["Item_LingWater"] = "灵初露",
    ["Item_ZaoHuaYuLu"] = "造化玉露",
    ["Item_Jiaozi"] = "饺子",
    ["Item_Wheat"] = "小麦",

    -- ================= [工具] =================
    ["Item_Yao_RabbitLuck"] = "兔妖的脚",
    ["Item_Yao_WolfAtk"] = "妖狼的尖牙",
    ["Item_Yao_SnakeHanLin"] = "妖蛇的寒鳞",
    ["Item_Yao_BearPiMao"] = "熊妖的脖颈毛",
    ["Item_Yao_TurtleKe"] = "巨龟的坚甲",

    --=================[丹药]=================
    ["Item_BasePracticeDrug"] = "筑基丹",
    ["Item_Dan_WuQiNoHunger2"] = "五气辟谷丹",
    ["Item_QiZhi"] = "启智丹",
    ["Item_Dan_SanHuaHuangJing"] = "三花黄精丹",
    ["Item_Dan_JingYuan"] = "精元丹",
    ["Item_Earth_LingZhi"] = "土灵丹",
    ["Item_Winter_LingZhi"] = "冬灵丹",
    ["Item_Fall_LingZhi"] = "秋灵丹",
    ["Item_Summer_LingZhi"] = "夏灵丹",
    ["Item_Spring_LingZhi"] = "春灵丹",
    ["Item_Dan_JingYuan2"] = "参芝九窍丸",
    ["Item_Dan_JingYuan3"] = "血竭散",
    ["Item_Dan_Ling"] = "聚灵丹",
    ["Item_Dan_Ling2"] = "紫阳丹",
    ["Item_Dan_PracticeRate"] = "黄庭丹",
    ["Item_Dan_PracticeSpeed"] = "黄芽丹",
    ["Item_Dan_CalmDown"] = "清心丹",
    ["Item_Dan_Happiness"] = "极乐丹",
    ["Item_Dan_NoHunger"] = "饮气丹",
    ["Item_Dan_NoHunger2"] = "辟谷丹",
    ["Item_Dan_NoHunger1"] = "兵粮丸",
    ["Item_Dan_LostSoul"] = "摄神丹",
    ["Item_Dan_DredgeQi1"] = "通脉散",
    ["Item_Dan_DredgeQi"] = "理气丹",
    ["Item_Dan_WuLingSan"] = "五灵散",
    ["Item_Dan_CureJinDamage"] = "庚金万化丸",
    ["Item_Dan_CureMuDamage"] = "碧春丹",
    ["Item_Dan_CureShuiDamage"] = "天一承气散",
    ["Item_Dan_CureHuoDamage"] = "火真丹",
    ["Item_Dan_CureTuDamage"] = "定坤丹",
    ["Item_Dan_CureFiveElementDamage"] = "五方化伤丹",
    ["Item_Dan_Restore"] = "归源散",
    ["Item_Dan_Insect"] = "灭蛊丹",
    ["Item_Dan_HundredRefine"] = "九转金丹",
    ["Item_Dan_IncreaseLife1"] = "长生丹",
    ["Item_Dan_IncreaseLife2"] = "玄牝续命散",
    ["Item_Dan_IncreaseLife3"] = "五极灵丹",
    ["Item_Dan_IncreaseLife4"] = "再造金丹",
    ["Item_Dan_IncreaseLife5"] = "未来星宿化劫丹",
    ["Item_Dan_IncreaseNeckCountdown1"] = "乾元避劫丹",
    ["Item_Dan_IncreaseNeckCountdown2"] = "碧血丹青",
    ["Item_Dan_SwordBall"] = "剑丸",
    ["Item_Dan_Defense"] = "真罡丹",
    ["Item_Dan_Ling3"] = "万灵散",
    ["Item_Dan_FiveBase1"] = "通天丸",
    ["Item_Dan_FiveBase2"] = "纳地丸",
    ["Item_Dan_FiveBase3"] = "逸仙丸",
    ["Item_Dan_FiveBase4"] = "明通丸",
    ["Item_Dan_FiveBase5"] = "神佑丸",
    ["Item_Dan_FiveBaseFromLife"] = "五毒五炁元神丹",
    ["Item_Dan_Fail4"] = "炼毁的丹药4",
    ["Item_Dan_Thin"] = "塑身丹",
    ["Item_Dan_Fat"] = "壮体丹",
    ["Item_Dan_FaceLock"] = "定颜丹",
    ["Item_Dan_FaceUnLock"] = "真容丹",
    ["Item_Dan_Soul1"] = "神泣丹",
    ["Item_Dan_Soul2"] = "通玄丹",
    ["Item_Dan_Soul3"] = "凝珀丹",
    ["Item_Dan_Soul4"] = "燃魂丹",
    ["Item_Dan_ReBorn"] = "玄牝重生丹",
    ["Item_Dan_ReBorn_4"] = "六道轮回丹",
    ["Item_Dan_LingYuanZhong"] = "灵源种",
    ["Item_Dan_LingYuanSha"] = "造化玉砂",
    ["Item_Dan_LongDan1"] = "龙魂真灵丹",
    ["Item_Dan_FengDan1"] = "凤魂真灵丹",
    ["Item_Dan_ZhuLongDan1"] = "阴阳真灵丹",
    ["Item_Dan_FenShen1"] = "盘古元神丹",
    ["Item_Dan_FenShen2"] = "造化同心丹",
    ["Item_Dan_FenShen3"] = "裂神丹",
    ["Item_Dan_TiShen"] = "替身丹",
    ["Item_Dan_TreeEXP"] = "天道神丹",
    ["Item_Dan_ExtremeLofty"] = "造化神丹",
    --=================[药物材料]=================
    ["Item_RedGinseng"] = "赤参",
    ["Item_PurpleGanodermaLucidum"] = "紫芝",
    ["Item_Cinnabar"] = "朱砂",
    ["Item_JadeEssence"] = "玉髓",
    ["Item_EarthEssence"] = "地母灵液",
    ["Item_EarthEssence1"] = "邪脉血泉",
    ["Item_MonsterBlood"] = "妖灵血",
    ["Item_Ginseng"] = "人参",
    ["Item_EarthEssence_1"] = "灵髓脂",
    ["Item_EarthEssence1_1"] = "血髓脂",
    ["Item_GanodermaLucidum"] = "芝草",
    ["Item_SoulPearl"] = "玄牝珠",
    ["Item_Mint"] = "清心草",
    ["Item_MagicHerb"] = "灵仙草",
    ["Item_Ginkgo"] = "银杏果",
    ["Item_SnakeGallbladder"] = "蛇胆",
    ["Item_BearGallbladder"] = "熊胆",
    ["Item_Healroot"] = "药草",
    ["Item_Hemostatics"] = "金疮药",
    ["Item_SmallCycle"] = "小还丹",
    ["Item_Plaster"] = "接骨膏",
    ["Item_StoneEssenceDrug"] = "石髓散",
    ["Item_Anodyne"] = "止痛散",
    ["Item_Laxative"] = "通泻散",
    ["Item_ThunderAir"] = "天劫之息",
    ["Item_XianBone"] = "仙人遗骨",
    ["Item_XianBoneBall"] = "神舍利",
    ["Item_ZaoHuaYuZi"] = "造化玉籽",
    ["Item_YuanHunLu"] = "元魂露",
    ["Item_XieHunLu"] = "邪魂露",
    ["Item_YanDaoGuo"] = "演道果",
    ["Item_QieDaoGuo"] = "窃道果",
    ["Item_XianShiChongSheng"] = "仙识邪念",
    ["Item_God_ZhiNianJieJing"] = "执念结晶",
    ["Item_WinterWarm"] = "冬虫",
    ["Item_SummerHerb"] = "夏草",
    ["Item_WinterHeat"] = "冬虫夏草",


    -- ================= [法宝 & 秘宝] =================
    ["Item_MiBao_ZhenWuDangMoShenJian"] = "真武荡魔剑",
    ["Item_MiBao_ZiXiaoChi"] = "紫霄尺",
    ["Item_Wonder_BaBaoGongDe"] = "八宝功德之心",
    ["Item_Wonder_WanDaoZunFaZuo"] = "万道尊法之心",
    ["Item_Wonder_QiQingQingTongShu"] = "七情之心",
    ["Item_Wonder_ZhouTianXingDouPan"] = "周天星斗之心",
    ["Item_Wonder_WuLongXuanJinTa"] = "玄阳之心",
    ["Item_Wonder_ShuShanJianChi"] = "剑之心",
    ["Item_Wonder_LingYuFeng"] = "灵玉之心",
    ["Item_Wonder_WanGuXieFaTan"] = "万骨之心",
    ["Item_Wonder_XuanCiTianKeng"] = "玄磁之心",
    ["Item_Wonder_QiShaShenBei"] = "七杀之心",
    ["Item_Wonder_XuanYinShengQuan"] = "玄阴之心",
    -- 秘宝
    ["Item_MiBao_WuDuZhuXianSword"] = "五毒诛仙剑",
    ["Item_MiBao_BaiLingZhanXianSword"] = "百灵斩仙剑",
    ["Item_MiBao_ShiErShaShenMoLingSha"] = "十二煞神魔灵砂",
    ["Item_MiBao_TianMoHuaXueShenDao"] = "天魔化血神刀",
    ["Item_MiBao_YinHunZhu"] = "饮魂珠",
    ["Item_MiBao_JiuTianYuanYangChi"] = "九天元阳尺",
    ["Item_MiBao_LongXinYinYangGui"] = "龙心阴阳圭",
    ["Item_MiBao_DaiShenZhu"] = "代身珠",
    ["Item_MiBao_QiJueShenZhen"] = "偷天七绝针",
    ["Item_MiBao_XiXingShenSuo"] = "吸星神梭",
    ["Item_MiBao_TaiYiFenGuangJian"] = "太乙分光剑",
    ["Item_MiBao_WuqiLeiFu"] = "五气雷符",
    ["Item_MiBao_JinFabao"] = "素色云界旗",
    ["Item_MiBao_MuFabao"] = "青莲宝色旗",
    ["Item_MiBao_ShuiFabao"] = "真武皂雕旗",
    ["Item_MiBao_HuoFabao"] = "离地焰光旗",
    ["Item_MiBao_TuFabao"] = "戊己杏黄旗",
    ["Item_MiBao_JinLianShenZuo"] = "金莲神座",
    ["Item_MiBao_TunLingShenJian"] = "吞灵神剪",
    ["Item_MiBao_ShenNongDing"] = "神农鼎",
    ["Item_MiBao_QingNingFeiYu"] = "清宁飞羽",
    ["Item_MiBao_YuanShenXinJian"] = "元神心剑",
    ["Item_MiBao_ZhuXianJian"] = "诛仙剑",
    ["Item_MiBao_LuXianJian"] = "戮仙剑",
    ["Item_MiBao_XianXianJian"] = "陷仙剑",
    ["Item_MiBao_JueXianJian"] = "绝仙剑",
    ["Item_MiBao_TianLangDing"] = "天狼蚊须钉",
    ["Item_MiBao_TianShu"] = "天枢剑",
    ["Item_MiBao_TianQuan"] = "天权剑",
    ["Item_MiBao_TianJi"] = "天玑剑",
    ["Item_MiBao_TianXuan"] = "天璇剑",
    ["Item_MiBao_YuHeng"] = "玉衡剑",
    ["Item_MiBao_KaiYang"] = "开阳剑",
    ["Item_MiBao_YaoGuang"] = "摇光剑",
    ["Item_MiBao_KuiHuaShenJian"] = "一剑",
    ["Item_MiBao_ZhuXianZhenTu"] = "诛仙阵图",
    ["Item_MiBao_QiXingZhenTu"] = "北斗真武戮魔阵图",
    ["Item_MiBao_TianDiWuFangZhenTu"] = "天地五方不灭阵图",
    ["Item_MiBao_LiuYuZhenTu"] = "诸天六御仪轨总图",
    ["Item_MiBao_LongXingZhenTu"] = "九御赋龙形阵图",
    ["Item_MiBao_FengHunZhenTu"] = "真凰羽剑阵图",
    ["Item_MiBao_YinYangZhenTu"] = "阴阳二行阵图",
    ["Item_MiBao_SanYinZhenTu"] = "三阴三绝阵图",
    ["Item_MiBao_BaMenZhenTu"] = "八门天劫剑阵图",
    ["Item_MiBao_ShenMuZhenTu"] = "先天甲乙木神阵图",
    ["Item_MiBao_WuYueZhenTu"] = "五峰镇归墟阵图",

    -- ================= [衣物] =================
    ["Item_SummerClothes"] = "薄衣衫",
    ["Item_SilkClothes"] = "清凉衣衫",
    ["Item_PracticeClothes"] = "修行衣衫",
    ["Item_FormalClothes"] = "休闲衣衫",
    ["Item_WinterClothes"] = "厚制衣衫",
    ["Item_SP_Clothes1"] = "龙鳞法衣",
    ["Item_SP_Clothes2"] = "阴寰法衣",
    ["Item_SP_Clothes3"] = "烬灭法衣",
    ["Item_SP_Clothes4"] = "蔽天法衣",
    ["Item_SP_Clothes5"] = "阳华羽衣",
    ["Item_SP_Clothes6"] = "日炎金袍",
    ["Item_SP_Clothes7"] = "火浣衣",
    ["Item_SP_Clothes8"] = "玄海流仙袍",
    ["Item_SP_Clothes9"] = "幽玄法衣",
    ["Item_SP_Clothes10"] = "青鹤云裳",
    ["Item_SummerTrousers"] = "薄下裳",
    ["Item_SilkTrousers"] = "清凉下裳",
    ["Item_PracticeTrousers"] = "修行下裳",
    ["Item_FormalTrousers"] = "休闲下裳",
    ["Item_WinterTrousers"] = "厚制下裳",
    ["Item_SP_Trousers1"] = "龙鳞下裳",
    ["Item_SP_Trousers2"] = "阴寰下裳",
    ["Item_SP_Trousers3"] = "烬灭下裳",
    ["Item_SP_Trousers4"] = "蔽天下裳",
    ["Item_SP_Trousers5"] = "阳华下裳",
    ["Item_SP_Trousers6"] = "日炎下裳",
    ["Item_SP_Trousers7"] = "火浣下裳",
    ["Item_SP_Trousers8"] = "玄海流仙裙",
    ["Item_SP_Trousers9"] = "幽玄下裳",
    ["Item_SP_Trousers10"] = "青鹤下裳",
    ["Item_WoodHat"] = "斗笠",
    ["Item_Hat"] = "帽子",

    -- ================= [其他] =================
    ["Item_Sys_Gong"] = "功法",
    ["Item_SoulCrystalYou"] = "幽珀",
    ["Item_SoulCrystalLing"] = "灵珀",
    ["Item_SoulCrystalNing"] = "宁珀",
    ["Item_SpellPaper"] = "符纸",
    ["Item_BenYuan_Jin"] = "金天道本源",
    ["Item_BenYuan_Shui"] = "水天道本源",
    ["Item_BenYuan_None"] = "无天道本源",
    ["Item_BenYuan_Mu"] = "木天道本源",
    ["Item_BenYuan_Huo"] = "火天道本源",
    ["Item_BenYuan_Tu"] = "土天道本源",
    ["Item_Yingbi1"] = "物品系统类-祈福硬币1",
    ["Item_Yingbi2"] = "物品系统类-祈福硬币2",
    ["Item_Yingbi3"] = "物品系统类-祈福硬币3",
    ["Item_Firecracker"] = "炮仗",
    ["Item_StoneBox"] = "物品系统类-石匣",
    ["Item_StoneBox2"] = "物品系统类-古旧石匣",
    ["Item_Other_JinJing"] = "先天庚辛金精",
    ["Item_Other_MuJing"] = "先天甲乙木精",
    ["Item_Other_ShuiJing"] = "先天壬癸水精",
    ["Item_Other_HuoJing"] = "先天丙丁火精",
    ["Item_Other_TuJing"] = "先天戊己土精",
    ["Item_Other_NoneJing"] = "先天元精",
    ["Item_LongEgg"] = "物品肉类-蛟龙的卵",
    ["Item_FengEgg"] = "物品肉类-凤凰的卵",
    ["Item_Boss_Fenghuangneidan"] = "凤凰内丹",
    ["Item_Boss_Fenghuanghuoyu"] = "凤凰火羽",
    ["Item_BossFeng_HuoYu"] = "炽烈的火羽",
    ["Item_BossFeng_GangYu"] = "凶凤的刚羽",
    ["Item_BossFeng_TouYu"] = "凶凤的烬灭羽",
    ["Item_BossFeng_WeiYu"] = "凶凤的蔽天羽",
    ["Item_BossFeng_Gu"] = "凶凤的坚空骨",
    ["Item_BossFeng_HongYu"] = "凶凤的真焱玉",
    ["Item_BossFeng_Meat"] = "凶凤的血肉",
    ["Item_DragonScale"] = "脱落的龙鳞",
    ["Item_BossLong_Jiao"] = "蛟龙的天角",
    ["Item_BossLong_Zhua"] = "蛟龙的罗刹爪",
    ["Item_BossLong_Lin"] = "蛟龙的玄鳞",
    ["Item_BossLong_NiLin"] = "蛟龙的逆鳞",
    ["Item_BossLong_Jing"] = "蛟龙的崩天筋",
    ["Item_BossLong_Meat"] = "蛟龙的血肉",
    ["Item_BossZhuLong_BaiLin"] = "洁白的大鳞",
    ["Item_BossZhuLong_HeiLin"] = "漆黑的大鳞",
    ["Item_BossZhuLong_TianLin"] = "烛龙的天鳞",
    ["Item_BossZhuLong_Eye"] = "阴阳之结晶",
    ["Item_BossZhuLong_LongYu"] = "混沌的龙玉",
    ["Item_BossZhuLong_Meat"] = "原初血肉",
    ["Item_BossFeng_FengYin"] = "凤纹古玉",
    ["Item_BossZhuLong_FengYin"] = "黑白色的古玉",
    ["Item_GodPractice_MiJuan_5"] = "太一遗物",
    ["Item_TaiYiMiDian"] = "太一秘典",
    ["Item_E_FaBaoBox"] = "太一宝匣法宝",
    ["Item_E_DanBox"] = "太一宝匣丹",
    ["Item_E_MiJiBox"] = "太一宝匣秘籍",
    ["Item_E_FuBox"] = "太一宝匣符",
}



local ItemManualCategoryMap = {
    -- ================= [材料] =================
    ["Item_LingStone"] = "Material",
    ["Item_LingStoneBlock"] = "Material",
    ["Item_LingStoneLeftover"] = "Material",
    ["Item_LingCrystal"] = "Material",
    ["Item_LingCrystalBlock"] = "Material",
    ["Item_LingCrystalLeftover"] = "Material",
    ["Item_Wood"] = "Material",
    ["Item_RoughWoodBlock"] = "Material",
    ["Item_WoodLeftover"] = "Material",
    ["Item_LingWood"] = "Material",
    ["Item_LingWoodBlock"] = "Material",
    ["Item_LingWoodLeftover"] = "Material",
    ["Item_HardWood"] = "Material",
    ["Item_HardWoodBlock"] = "Material",
    ["Item_HardWoodLeftover"] = "Material",
    ["Item_ParasolWood"] = "Material",
    ["Item_ParasolWoodBlock"] = "Material",
    ["Item_ParasolWoodLeftover"] = "Material",
    ["Item_Stone"] = "Material",
    ["Item_BrownRock"] = "Material",
    ["Item_BrownRockBlock"] = "Material",
    ["Item_BrownRockLeftover"] = "Material",
    ["Item_GrayRock"] = "Material",
    ["Item_GrayRockBlock"] = "Material",
    ["Item_GrayRockLeftover"] = "Material",
    ["Item_Marble"] = "Material",
    ["Item_MarbleBlock"] = "Material",
    ["Item_MarbleLeftover"] = "Material",
    ["Item_Jade"] = "Material",
    ["Item_JadeBlock"] = "Material",
    ["Item_JadeLeftover"] = "Material",
    ["Item_SkyStone"] = "Material",
    ["Item_SkyStoneBlock"] = "Material",
    ["Item_SkyStoneLeftover"] = "Material",
    ["Item_IronBlock"] = "Material",
    ["Item_IronRock"] = "Material",
    ["Item_IronRockLeftover"] = "Material",
    ["Item_DarksteelBlock"] = "Material",
    ["Item_DarksteelRock"] = "Material",
    ["Item_DarksteelRockLeftover"] = "Material",
    ["Item_CopperBlock"] = "Material",
    ["Item_CopperBlock1"] = "Material",
    ["Item_CopperRock"] = "Material",
    ["Item_CopperRockLeftover"] = "Material",
    ["Item_SilverBlock"] = "Material",
    ["Item_SilverBlock1"] = "Material",
    ["Item_SilverRock"] = "Material",
    ["Item_SilverRockLeftover"] = "Material",
    ["Item_StarEssence"] = "Material",
    ["Item_StarEssenceBlock"] = "Material",
    ["Item_StarEssenceLeftover"] = "Material",
    ["Item_Cotton"] = "Material",
    ["Item_CottonCloth"] = "Material",
    ["Item_FeiLeather"] = "Material",
    ["Item_LuShuLeather"] = "Material",
    ["Item_YaoLeather"] = "Material",
    ["Item_YaoLeather1"] = "Material",
    ["Item_BearLeather"] = "Material",
    ["Item_RabbitLeather"] = "Material",
    ["Item_BoarLeather"] = "Material",
    ["Item_WolfLeather"] = "Material",
    ["Item_BlackCloth"] = "Material",
    ["Item_BlueCloth"] = "Material",
    ["Item_PurpleCloth"] = "Material",
    ["Item_RedCloth"] = "Material",
    ["Item_WhiteCloth"] = "Material",
    ["Item_YellowCloth"] = "Material",
    ["Item_Shit"] = "Material",
    ["Item_DragonShit"] = "Material",
    ["Item_ExtremeJade"] = "Material",
    ["Item_StoneEssence"] = "Material",

    -- =================[Food - 食物]=================
    ["Item_Cake"] = "Food",
    ["Item_Jerky"] = "Food",
    ["Item_PreservedFruit"] = "Food",
    ["Item_Yao_BoarMeat"] = "Food",
    ["Item_HomeFood"] = "Food",
    ["Item_DeliciousFood"] = "Food",
    ["Item_DelicacyFood"] = "Food",
    ["Item_HorribleMeal"] = "Food",
    ["Item_Flour"] = "Food",
    ["Item_Pear"] = "Food",
    ["Item_Mushroom"] = "Food",
    ["Item_Lotusroot"] = "Food",
    ["Item_Fruit"] = "Food",
    ["Item_LingWater"] = "Food",
    ["Item_ZaoHuaYuLu"] = "Food",
    ["Item_Jiaozi"] = "Food",
    ["Item_Wheat"] = "Food",

    -- =================[Tool - 工具/武器]=================
    ["Item_Yao_RabbitLuck"] = "Tool",
    ["Item_Yao_WolfAtk"] = "Tool",
    ["Item_Yao_SnakeHanLin"] = "Tool",
    ["Item_Yao_BearPiMao"] = "Tool",
    ["Item_Yao_TurtleKe"] = "Tool",

    -- =================[丹药]=================
    ["Item_BasePracticeDrug"] = "Yao",
    ["Item_Dan_WuQiNoHunger2"] = "Yao",
    ["Item_QiZhi"] = "Yao",
    ["Item_Dan_SanHuaHuangJing"] = "Yao",
    ["Item_Dan_JingYuan"] = "Yao",
    ["Item_Earth_LingZhi"] = "Yao",
    ["Item_Winter_LingZhi"] = "Yao",
    ["Item_Fall_LingZhi"] = "Yao",
    ["Item_Summer_LingZhi"] = "Yao",
    ["Item_Spring_LingZhi"] = "Yao",
    ["Item_Dan_JingYuan2"] = "Yao",
    ["Item_Dan_JingYuan3"] = "Yao",
    ["Item_Dan_Ling"] = "Yao",
    ["Item_Dan_Ling2"] = "Yao",
    ["Item_Dan_PracticeRate"] = "Yao",
    ["Item_Dan_PracticeSpeed"] = "Yao",
    ["Item_Dan_CalmDown"] = "Yao",
    ["Item_Dan_Happiness"] = "Yao",
    ["Item_Dan_NoHunger"] = "Yao",
    ["Item_Dan_NoHunger2"] = "Yao",
    ["Item_Dan_NoHunger1"] = "Yao",
    ["Item_Dan_LostSoul"] = "Yao",
    ["Item_Dan_DredgeQi1"] = "Yao",
    ["Item_Dan_DredgeQi"] = "Yao",
    ["Item_Dan_WuLingSan"] = "Yao",
    ["Item_Dan_CureJinDamage"] = "Yao",
    ["Item_Dan_CureMuDamage"] = "Yao",
    ["Item_Dan_CureShuiDamage"] = "Yao",
    ["Item_Dan_CureHuoDamage"] = "Yao",
    ["Item_Dan_CureTuDamage"] = "Yao",
    ["Item_Dan_CureFiveElementDamage"] = "Yao",
    ["Item_Dan_Restore"] = "Yao",
    ["Item_Dan_Insect"] = "Yao",
    ["Item_Dan_HundredRefine"] = "Yao",
    ["Item_Dan_IncreaseLife1"] = "Yao",
    ["Item_Dan_IncreaseLife2"] = "Yao",
    ["Item_Dan_IncreaseLife3"] = "Yao",
    ["Item_Dan_IncreaseLife4"] = "Yao",
    ["Item_Dan_IncreaseLife5"] = "Yao",
    ["Item_Dan_IncreaseNeckCountdown1"] = "Yao",
    ["Item_Dan_IncreaseNeckCountdown2"] = "Yao",
    ["Item_Dan_SwordBall"] = "Yao",
    ["Item_Dan_Defense"] = "Yao",
    ["Item_Dan_Ling3"] = "Yao",
    ["Item_Dan_FiveBase1"] = "Yao",
    ["Item_Dan_FiveBase2"] = "Yao",
    ["Item_Dan_FiveBase3"] = "Yao",
    ["Item_Dan_FiveBase4"] = "Yao",
    ["Item_Dan_FiveBase5"] = "Yao",
    ["Item_Dan_FiveBaseFromLife"] = "Yao",
    ["Item_Dan_Fail4"] = "Yao",
    ["Item_Dan_Thin"] = "Yao",
    ["Item_Dan_Fat"] = "Yao",
    ["Item_Dan_FaceLock"] = "Yao",
    ["Item_Dan_FaceUnLock"] = "Yao",
    ["Item_Dan_Soul1"] = "Yao",
    ["Item_Dan_Soul2"] = "Yao",
    ["Item_Dan_Soul3"] = "Yao",
    ["Item_Dan_Soul4"] = "Yao",
    ["Item_Dan_ReBorn"] = "Yao",
    ["Item_Dan_ReBorn_4"] = "Yao",
    ["Item_EarthEssence_1"] = "Yao",
    ["Item_EarthEssence1_1"] = "Yao",
    ["Item_Dan_LingYuanZhong"] = "Yao",
    ["Item_Dan_LingYuanSha"] = "Yao",
    ["Item_Dan_LongDan1"] = "Yao",
    ["Item_Dan_FengDan1"] = "Yao",
    ["Item_Dan_ZhuLongDan1"] = "Yao",
    ["Item_Dan_FenShen1"] = "Yao",
    ["Item_Dan_FenShen2"] = "Yao",
    ["Item_Dan_FenShen3"] = "Yao",
    ["Item_Dan_TiShen"] = "Yao",
    ["Item_Dan_TreeEXP"] = "Yao",
    ["Item_Dan_ExtremeLofty"] = "Yao",
    --=================[药物材料]=================
    ["Item_RedGinseng"] = "Yao",
    ["Item_PurpleGanodermaLucidum"] = "Yao",
    ["Item_Cinnabar"] = "Yao",
    ["Item_JadeEssence"] = "Yao",
    ["Item_EarthEssence"] = "Yao",
    ["Item_EarthEssence1"] = "Yao",
    ["Item_MonsterBlood"] = "Yao",
    ["Item_Ginseng"] = "Yao",
    ["Item_GanodermaLucidum"] = "Yao",
    ["Item_SoulPearl"] = "Yao",
    ["Item_Mint"] = "Yao",
    ["Item_MagicHerb"] = "Yao",
    ["Item_Ginkgo"] = "Yao",
    ["Item_SnakeGallbladder"] = "Yao",
    ["Item_BearGallbladder"] = "Yao",
    ["Item_Healroot"] = "Yao",
    ["Item_Hemostatics"] = "Yao",
    ["Item_SmallCycle"] = "Yao",
    ["Item_Plaster"] = "Yao",
    ["Item_StoneEssenceDrug"] = "Yao",
    ["Item_Anodyne"] = "Yao",
    ["Item_Laxative"] = "Yao",
    ["Item_ThunderAir"] = "Yao",
    ["Item_XianBone"] = "Yao",
    ["Item_XianBoneBall"] = "Yao",
    ["Item_ZaoHuaYuZi"] = "Yao",
    ["Item_YuanHunLu"] = "Yao",
    ["Item_XieHunLu"] = "Yao",
    ["Item_YanDaoGuo"] = "Yao",
    ["Item_QieDaoGuo"] = "Yao",
    ["Item_XianShiChongSheng"] = "Yao",
    ["Item_God_ZhiNianJieJing"] = "Yao",
    ["Item_WinterWarm"] = "Yao",
    ["Item_SummerHerb"] = "Yao",
    ["Item_WinterHeat"] = "Yao",

    -- =================[Fabao - 法宝/秘宝]=================
    ["Item_Wonder_BaBaoGongDe"] = "Fabao",
    ["Item_MiBao_ZiXiaoChi"] = "Fabao",
    ["Item_Wonder_WanDaoZunFaZuo"] = "Fabao",
    ["Item_Wonder_QiQingQingTongShu"] = "Fabao",
    ["Item_Wonder_ZhouTianXingDouPan"] = "Fabao",
    ["Item_Wonder_WuLongXuanJinTa"] = "Fabao",
    ["Item_Wonder_ShuShanJianChi"] = "Fabao",
    ["Item_Wonder_LingYuFeng"] = "Fabao",
    ["Item_Wonder_WanGuXieFaTan"] = "Fabao",
    ["Item_Wonder_XuanCiTianKeng"] = "Fabao",
    ["Item_Wonder_QiShaShenBei"] = "Fabao",
    ["Item_Wonder_XuanYinShengQuan"] = "Fabao",
    -- 秘宝
    ["Item_MiBao_WuDuZhuXianSword"] = "Fabao",
    ["Item_MiBao_ZhenWuDangMoShenJian"] = "Fabao",
    ["Item_MiBao_BaiLingZhanXianSword"] = "Fabao",
    ["Item_MiBao_ShiErShaShenMoLingSha"] = "Fabao",
    ["Item_MiBao_TianMoHuaXueShenDao"] = "Fabao",
    ["Item_MiBao_YinHunZhu"] = "Fabao",
    ["Item_MiBao_JiuTianYuanYangChi"] = "Fabao",
    ["Item_MiBao_LongXinYinYangGui"] = "Fabao",
    ["Item_MiBao_DaiShenZhu"] = "Fabao",
    ["Item_MiBao_QiJueShenZhen"] = "Fabao",
    ["Item_MiBao_XiXingShenSuo"] = "Fabao",
    ["Item_MiBao_TaiYiFenGuangJian"] = "Fabao",
    ["Item_MiBao_WuqiLeiFu"] = "Fabao",
    ["Item_MiBao_JinFabao"] = "Fabao",
    ["Item_MiBao_MuFabao"] = "Fabao",
    ["Item_MiBao_ShuiFabao"] = "Fabao",
    ["Item_MiBao_HuoFabao"] = "Fabao",
    ["Item_MiBao_TuFabao"] = "Fabao",
    ["Item_MiBao_JinLianShenZuo"] = "Fabao",
    ["Item_MiBao_TunLingShenJian"] = "Fabao",
    ["Item_MiBao_ShenNongDing"] = "Fabao",
    ["Item_MiBao_QingNingFeiYu"] = "Fabao",
    ["Item_MiBao_YuanShenXinJian"] = "Fabao",
    ["Item_MiBao_ZhuXianJian"] = "Fabao",
    ["Item_MiBao_LuXianJian"] = "Fabao",
    ["Item_MiBao_XianXianJian"] = "Fabao",
    ["Item_MiBao_JueXianJian"] = "Fabao",
    ["Item_MiBao_TianLangDing"] = "Fabao",
    ["Item_MiBao_TianShu"] = "Fabao",
    ["Item_MiBao_TianQuan"] = "Fabao",
    ["Item_MiBao_TianJi"] = "Fabao",
    ["Item_MiBao_TianXuan"] = "Fabao",
    ["Item_MiBao_YuHeng"] = "Fabao",
    ["Item_MiBao_KaiYang"] = "Fabao",
    ["Item_MiBao_YaoGuang"] = "Fabao",
    ["Item_MiBao_KuiHuaShenJian"] = "Fabao",
    -- 阵图
    ["Item_MiBao_ZhuXianZhenTu"] = "Fabao",
    ["Item_MiBao_QiXingZhenTu"] = "Fabao",
    ["Item_MiBao_TianDiWuFangZhenTu"] = "Fabao",
    ["Item_MiBao_LiuYuZhenTu"] = "Fabao",
    ["Item_MiBao_LongXingZhenTu"] = "Fabao",
    ["Item_MiBao_FengHunZhenTu"] = "Fabao",
    ["Item_MiBao_YinYangZhenTu"] = "Fabao",
    ["Item_MiBao_SanYinZhenTu"] = "Fabao",
    ["Item_MiBao_BaMenZhenTu"] = "Fabao",
    ["Item_MiBao_ShenMuZhenTu"] = "Fabao",
    ["Item_MiBao_WuYueZhenTu"] = "Fabao",

    -- =================[Dress - 衣物] =================
    ["Item_SummerClothes"] = "Dress",
    ["Item_SilkClothes"] = "Dress",
    ["Item_PracticeClothes"] = "Dress",
    ["Item_FormalClothes"] = "Dress",
    ["Item_WinterClothes"] = "Dress",
    ["Item_SP_Clothes1"] = "Dress",
    ["Item_SP_Clothes2"] = "Dress",
    ["Item_SP_Clothes3"] = "Dress",
    ["Item_SP_Clothes4"] = "Dress",
    ["Item_SP_Clothes5"] = "Dress",
    ["Item_SP_Clothes6"] = "Dress",
    ["Item_SP_Clothes7"] = "Dress",
    ["Item_SP_Clothes8"] = "Dress",
    ["Item_SP_Clothes9"] = "Dress",
    ["Item_SP_Clothes10"] = "Dress",
    ["Item_SummerTrousers"] = "Dress",
    ["Item_SilkTrousers"] = "Dress",
    ["Item_PracticeTrousers"] = "Dress",
    ["Item_FormalTrousers"] = "Dress",
    ["Item_WinterTrousers"] = "Dress",
    ["Item_SP_Trousers1"] = "Dress",
    ["Item_SP_Trousers2"] = "Dress",
    ["Item_SP_Trousers3"] = "Dress",
    ["Item_SP_Trousers4"] = "Dress",
    ["Item_SP_Trousers5"] = "Dress",
    ["Item_SP_Trousers6"] = "Dress",
    ["Item_SP_Trousers7"] = "Dress",
    ["Item_SP_Trousers8"] = "Dress",
    ["Item_SP_Trousers9"] = "Dress",
    ["Item_SP_Trousers10"] = "Dress",
    ["Item_WoodHat"] = "Dress",
    ["Item_Hat"] = "Dress",

    -- ================= [其他] =================
    ["Item_Sys_Gong"] = "Other",
    ["Item_SoulCrystalYou"] = "Other",
    ["Item_SoulCrystalLing"] = "Other",
    ["Item_SoulCrystalNing"] = "Other",
    ["Item_SpellPaper"] = "Other",
    ["Item_BenYuan_Jin"] = "Other",
    ["Item_BenYuan_Shui"] = "Other",
    ["Item_BenYuan_None"] = "Other",
    ["Item_BenYuan_Mu"] = "Other",
    ["Item_BenYuan_Huo"] = "Other",
    ["Item_BenYuan_Tu"] = "Other",
    ["Item_Yingbi1"] = "Other",
    ["Item_Yingbi2"] = "Other",
    ["Item_Yingbi3"] = "Other",
    ["Item_Firecracker"] = "Other",
    ["Item_StoneBox"] = "Other",
    ["Item_StoneBox2"] = "Other",
    ["Item_Other_JinJing"] = "Other",
    ["Item_Other_MuJing"] = "Other",
    ["Item_Other_ShuiJing"] = "Other",
    ["Item_Other_HuoJing"] = "Other",
    ["Item_Other_TuJing"] = "Other",
    ["Item_Other_NoneJing"] = "Other",
    ["Item_LongEgg"] = "Other",
    ["Item_FengEgg"] = "Other",
    ["Item_Boss_Fenghuangneidan"] = "Other",
    ["Item_Boss_Fenghuanghuoyu"] = "Other",
    ["Item_BossFeng_HuoYu"] = "Other",
    ["Item_BossFeng_GangYu"] = "Other",
    ["Item_BossFeng_TouYu"] = "Other",
    ["Item_BossFeng_WeiYu"] = "Other",
    ["Item_BossFeng_Gu"] = "Other",
    ["Item_BossFeng_HongYu"] = "Other",
    ["Item_BossFeng_Meat"] = "Other",
    ["Item_DragonScale"] = "Other",
    ["Item_BossLong_Jiao"] = "Other",
    ["Item_BossLong_Zhua"] = "Other",
    ["Item_BossLong_Lin"] = "Other",
    ["Item_BossLong_NiLin"] = "Other",
    ["Item_BossLong_Jing"] = "Other",
    ["Item_BossLong_Meat"] = "Other",
    ["Item_BossZhuLong_BaiLin"] = "Other",
    ["Item_BossZhuLong_HeiLin"] = "Other",
    ["Item_BossZhuLong_TianLin"] = "Other",
    ["Item_BossZhuLong_Eye"] = "Other",
    ["Item_BossZhuLong_LongYu"] = "Other",
    ["Item_BossZhuLong_Meat"] = "Other",
    ["Item_BossFeng_FengYin"] = "Other",
    ["Item_BossZhuLong_FengYin"] = "Other",
    ["Item_GodPractice_MiJuan_5"] = "Other",
    ["Item_TaiYiMiDian"] = "Other",
    ["Item_E_FaBaoBox"] = "Other",
    ["Item_E_DanBox"] = "Other",
    ["Item_E_MiJiBox"] = "Other",
    ["Item_E_FuBox"] = "Other",
}


--中文名映射，非必要不要动
local ItemCategories = {
    { id = "Food", name = "食物" },
    { id = "Material", name = "材料" },
    { id = "Yao", name = "丹药" },
    { id = "Fabao", name = "法宝" },
    { id = "Tool", name = "武器" },
    { id = "Dress", name = "衣物" },
    { id = "Other", name = "其他" },
}



function MyMod:OnEnter()
    self:InitItemCategoryCache() -- 【新增】初始化物品分类缓存
    self.mod_enable = true
    local Event = GameMain:GetMod("_Event")

    --先解绑旧的事件，防止热重载后监听器堆叠导致多按钮/卡顿
    if Event.UnregisterEvent then
        Event:UnregisterEvent("MyMod")
    end

    -- 1. 注册NPC选中事件
    Event:RegisterEvent(g_emEvent.SelectNpc, function(evt, npc, objs)
        self:HandleSelection(evt, npc, objs)
    end, "MyMod")

    -- 2. 注册物品选中事件 (支持物品)
    Event:RegisterEvent(g_emEvent.SelectItem, function(evt, item, objs)
        self:HandleSelection(evt, item, objs)
    end, "MyMod")

    -- 3. 注册建筑选中事件 (支持建筑)
    Event:RegisterEvent(g_emEvent.SelectBuilding, function(evt, building, objs)
        self:HandleSelection(evt, building, objs)
    end, "MyMod")
end

-- 通用的对象选中处理函数
function MyMod:HandleSelection(evt, thing, objs)
    if not self.mod_enable then return end
    if not thing or not thing.ThingType then return end

    if thing == self.last_thing then
        return
    end

    if thing and thing.ThingType == g_emThingType.Item then
        self.selectedThing = thing
    end

    -- 清理旧对象
    if self.last_thing and self.last_thing.RemoveBtnData then
        self.last_thing:RemoveBtnData("萌新")
    end

    -- 清理新对象 (确保新对象上没有残留的按钮)
    if thing.RemoveBtnData then
        thing:RemoveBtnData("萌新")
    end

    thing:AddBtnData(
        "萌新",
        "Spr/Preview.png",
        "GameMain:GetMod('MyMod'):TriggerMainUI(bind)",
        "打开萌新Mod器界面",
        nil
    )

    self.last_thing = thing
end

-- 主界面触发逻辑
function MyMod:TriggerMainUI(thing)
    self.currentNpc = thing

    local helper = nil
    local activeNpc = Map.Things:GetActiveNpcs()[0]

    if thing.ThingType == g_emThingType.Npc then
        helper = CS.XiaWorld.NpcLuaHelper(thing)
    elseif activeNpc and activeNpc.ThingType == g_emThingType.Npc then
        helper = CS.XiaWorld.NpcLuaHelper(activeNpc)
    else
        if me and me.TriggerStory then
            me:TriggerStory("MyMod_MainUI")
            return
        else
            CS.WorldLuaHelper():ShowMsgBox("错误：无法打开菜单\n请先选择一个 NPC")
            return
        end
    end

    if helper then
        helper:TriggerStory("MyMod_MainUI")
    end
end

MyMod.ItemCache = {}

function MyMod:InitItemCategoryCache()
    -- 初始化缓存
    self.ItemCache = {}
    for i, cat in ipairs(ItemCategories) do
        self.ItemCache[cat.id] = {}
    end
    self.ItemCache["Other"] = {}

    -- 默认数量缓存 (用于记录不同物品的默认堆叠数)
    self.ItemDefCache = {}

    local mapListDef = CS.XiaWorld.ThingMgr.Instance.m_mapThingDefs[2]
    if mapListDef == nil then return end

    for k, v in pairs(mapListDef) do
        if v ~= nil and v.Name ~= nil then
            --  获取物品的基础数据 (默认数量)
            local maxStack = v.MaxStack or 1
            local defaultCount = 50
            if maxStack <= 1 then defaultCount = 1 end

            -- 直接查询手动分类表
            local catID = ItemManualCategoryMap[v.Name]

            -- 处理分类逻辑
            if catID and self.ItemCache[catID] then
                -- 获取中文名 (优先使用itemNameMap，如果没有就用ID)
                local cnName = itemNameMap[v.Name] or v.Name

                table.insert(self.ItemCache[catID], {
                    id = v.Name,
                    name = cnName,
                    count = defaultCount
                })

                -- 记录该物品的默认数量，供后续使用
                self.ItemDefCache[v.Name] = { count = defaultCount }
            elseif itemNameMap[v.Name] then
                -- 【不在手动表中，但在名字表中】
                -- 这通常代表它是 Mod 新增的物品，或者还没来得及维护到分类表中。
                -- 为了保证稳定性，统一归入“其他”分类。

                table.insert(self.ItemCache["Other"], {
                    id = v.Name,
                    name = itemNameMap[v.Name],
                    count = defaultCount
                })

                self.ItemDefCache[v.Name] = { count = defaultCount }
            end
        end
    end
end

-- 获取某分类下的物品列表
function MyMod:GetItemsByCategory(categoryId)
    return self.ItemCache[categoryId] or {}
end

function MyMod:ItemAdd_OpenItemList(me, categoryId)
    local items = self:GetItemsByCategory(categoryId)

    if #items == 0 then
        CS.WorldLuaHelper():ShowMsgBox("该分类下没有找到匹配的物品")
        return
    end

    table.sort(items, function(a, b) return a.name < b.name end)

    local displayList = {}
    local idMap = {}

    -- 构建显示列表
    for i, v in ipairs(items) do
        local countStr = ""
        if v.count == 1 then
            --countStr = "(唯一)"
        else
            countStr = "(x" .. v.count .. ")"
        end

        displayList[i] = v.name .. " " .. countStr
        idMap[i] = v.id
    end
    table.insert(displayList, "返回分类")

    local mod = self

    local catName = categoryId
    for _, v in ipairs(ItemCategories) do
        if v.id == categoryId then
            catName = v.name; break
        end
    end

    world:ShowStoryBox(
        "请选择物品",
        "选择: " .. catName,
        displayList,
        function(Key)
            local index = Key + 1
            if index == #displayList then
                mod:ItemAdd_OpenCategoryMenu(me)
                return
            end

            local itemId = idMap[index]

            -- 缓存中读取该物品的默认数量
            local data = mod.ItemDefCache[itemId]
            local count = 50
            if data then
                count = data.count
            end

            -- 执行添加
            mod:ItemAdd_GiveStack(me, itemId, count)

            -- 添加后自动刷新当前列表
            mod:ItemAdd_OpenItemList(me, categoryId)
        end
    )
end

function MyMod:ItemAdd_GiveStack(me, itemId, count)
    if not me then
        CS.WorldLuaHelper():ShowMsgBox("错误：当前没有NPC对象")
        return
    end
    if not itemId or itemId == "" then return end

    local cnt = tonumber(count) or 100

    me:DropAwardItem(itemId, cnt)

    local name = itemNameMap and itemNameMap[itemId] or itemId

    me:AddMsg("获得：" .. name .. " x" .. tostring(cnt))
end

-- 物品翻倍
function MyMod:Comprehensive_Double()
    local item = self.selectedThing

    if not item or item.ThingType ~= g_emThingType.Item then
        CS.WorldLuaHelper():ShowMsgBox("错误：未选中物品\n请先点击选中一个物品，再使用此功能")
        return
    end

    local count = item.Count
    local targetCount = count * 2
    item:ChangeCount(targetCount)

    CS.WorldLuaHelper():ShowMsgBox("【物品翻倍】\n" .. count .. " -> " .. targetCount)
end

-- 2. 物品幽淬
function MyMod:Comprehensive_DarkQuench()
    local item = self.currentNpc

    if not item or item.ThingType ~= g_emThingType.Item then
        CS.WorldLuaHelper():ShowMsgBox("错误：未选中物品\n请先点击选中一个物品")
        return
    end

    if item.Rate < 12 then
        -- 100 是成功率，设为 100 表示必然成功
        item:SoulCrystalYouPowerUp(100)
        CS.WorldLuaHelper():ShowMsgBox("【幽淬】成功！\n物品品质 +1")
    else
        CS.WorldLuaHelper():ShowMsgBox("该物品品质已极高 (12+)，无需幽淬")
    end
end

-- 3. 物品灵粹
function MyMod:Comprehensive_SpiritQuench()
    local item = self.currentNpc

    if not item or item.ThingType ~= g_emThingType.Item then
        CS.WorldLuaHelper():ShowMsgBox("错误：未选中物品\n请先点击选中一个物品")
        return
    end

    -- 灵淬通常没有品质限制，直接执行
    item:SoulCrystalLingPowerUp(100)

    CS.WorldLuaHelper():ShowMsgBox("【灵粹】成功！")
end

-- 4. 天劫 (仅限法宝)
function MyMod:Comprehensive_HeavenlyTribulation()
    local item = self.currentNpc

    if not item or item.ThingType ~= g_emThingType.Item then
        CS.WorldLuaHelper():ShowMsgBox("错误：未选中物品\n请先点击选中一个物品")
        return
    end

    -- 检查是否是法宝
    if item.IsFaBao == true then
        -- 循环增加天劫数 (参考 MultiItem: 增加50重)
        for i = 1, 50 do
            item.Fabao:AddGodCount(1);
        end
        CS.WorldLuaHelper():ShowMsgBox("【天劫】成功！\n已增加 50 重天劫")
    else
        CS.WorldLuaHelper():ShowMsgBox("错误：当前选中的不是法宝\n只有法宝才能渡劫")
    end
end

-- 杂项映射表
local SettingDisplayNames = {
    ["QuickWork"] = "快速工作",
    ["QuickBuild"] = "快速建造",
    ["NoEvent"] = "无事件",
    ["NoNeed"] = "无需求",
    ["NoDayNight"] = "无昼夜",
    ["NoBurning"] = "不可燃",
    ["CloseAutoSave"] = "关闭自动存档",
    ["KnowEveryGod"] = "全知",
    ["AllGod"] = "全员无敌",
    ["NoFog"] = "无地图迷雾",
    ["LingView"] = "灵气动态效果",
    ["KongMing"] = "孔明灯工作"
}

-- 天气映射表
local WeatherNameMap = {
    ["SunnyDay"] = "晴天",
    ["Overcast"] = "阴天",
    ["LightRain"] = "小雨",
    ["HeavyRain"] = "大雨",
    ["LightSnow"] = "小雪",
    ["HeavySnow"] = "大雪",
    ["DenseFog"] = "大雾",
    ["MouldRains"] = "梅雨",
    ["Drought"] = "干旱",
    ["Rainstorm"] = "暴雨",
    ["Fohn"] = "焚风",
    ["DustStorm"] = "尘暴",
    ["Miasma"] = "瘴气",
    ["PermanentNight"] = "永夜",
    ["LightningStorm"] = "雷暴",
    ["HeatWave"] = "酷暑",
    ["ColdWave"] = "凛冬",
    ["HeatWaveInWinter"] = "暖流(冬)",
    ["ColdWaveInSummer"] = "凉风(夏)",
    ["SpringAir"] = "春天气息",
    ["HarvestAir"] = "丰收气息",
    ["Melancholy"] = "愁绪弥漫",
    ["Impetuous"] = "浮躁之风",
    ["Ambiguous"] = "暧昧空气",
    ["LingRarefiedWave"] = "灵气枯潮",
    ["LingUpWave"] = "灵气爆发",
    ["LingUpWave_Little"] = "灵气弥漫(小)",
    ["LingUpWave_Sp"] = "灵气狂潮",
    ["LingUpWave_Big"] = "灵气澎湃",
    ["LingRarefiedWave_Big"] = "灵气枯竭",
    ["JinLingMiMan"] = "金灵弥漫",
    ["MuLingMiMan"] = "木灵弥漫",
    ["ShuiLingMiMan"] = "水灵弥漫",
    ["HuoLingMiMan"] = "火灵弥漫",
    ["TuLingMiMan"] = "土灵弥漫",
    ["Elixir_Wu"] = "混元之气",
    ["Elixir_Jin"] = "金盈之气",
    ["Elixir_Mu"] = "木盈之气",
    ["Elixir_Shui"] = "水盈之气",
    ["Elixir_Huo"] = "火盈之气",
    ["Elixir_Tu"] = "土盈之气",
    ["LightningStormNoLong"] = "雷暴(无龙)",
    ["FohnNoFeng"] = "焚风(无风)",
    ["jiaolong_baoyu"] = "暴雨(蛟龙)",
    ["LuShu_SunnyDay"] = "鹿蜀晴天",
    ["Fei_HeavyRain"] = "蜚大雨",
    ["Fei_Overcast"] = "蜚阴天",
    ["MuYu_LightRain"] = "木雨剑小雨",
    ["ZuShiBiHu"] = "仙界气息",
    ["YinChaos"] = "阴之永夜(奇石)",
    ["Weather_Magic_ZhenShuiJieJie"] = "九阴真水界",
    ["Weather_Magic_BeiDouJianJie"] = "北斗剑界",
    ["Weather_Magic_ZhenHuoJieJie"] = "九阳神火界",
    ["FireRain"] = "中雨(灭火)",
    ["Hotpot_Heat"] = "热浪(地肺)",
    ["ColdHole_Cold"] = "寒气(玄冰)",
    ["Lightning_DragonHole"] = "雷暴(洞穴)",
    ["DustStorm_Dimu"] = "尘暴(地母)",
    ["xiongfeng_lieyang"] = "烈阳术(凶凤)",
    ["xiongfeng_suneye"] = "太阳之眼(凶凤)",
    ["zhulong_day"] = "阳之永昼(烛龙)",
    ["zhulong_night"] = "阴之永夜(烛龙)"
}


function MyMod:ShowMap()
    local map = Map.Size - 1
    for x = 0, map do for y = 0, map do CS.MapRender.Instance.Fog:Unfog(x, y) end end
end

function MyMod:SyncGameSettings()
    local GameMain = CS.GameMain.Instance
    local function getFlag(id) return World:GetFlag(id) end
    if getFlag(6100) == 1 then GameMain.QuickWork = true elseif getFlag(6100) == 2 then GameMain.QuickWork = false end
    if getFlag(6101) == 1 then GameMain.QuickBuild = true elseif getFlag(6101) == 2 then GameMain.QuickBuild = false end
    if getFlag(6102) == 1 then GameMain.NoEvent = true elseif getFlag(6102) == 2 then GameMain.NoEvent = false end
    if getFlag(6104) == 1 then GameMain.NoNeed = true elseif getFlag(6104) == 2 then GameMain.NoNeed = false end
    if getFlag(6105) == 1 then GameMain.NoDayNight = true elseif getFlag(6105) == 2 then GameMain.NoDayNight = false end
    if getFlag(6107) == 1 then GameMain.NoBurning = true elseif getFlag(6107) == 2 then GameMain.NoBurning = false end
    if getFlag(6108) == 1 then GameMain.CloseAutoSave = true elseif getFlag(6108) == 2 then GameMain.CloseAutoSave = false end
    if getFlag(6111) == 1 then GameMain.KnowEveryGod = true elseif getFlag(6111) == 2 then GameMain.KnowEveryGod = false end
    if getFlag(6112) == 1 then GameMain.AllGod = true elseif getFlag(6112) == 2 then GameMain.AllGod = false end
    if getFlag(6113) == 1 then
        GameMain.NoFog = true; self:ShowMap()
    elseif getFlag(6113) == 2 then GameMain.NoFog = false end
    if getFlag(6114) == 1 then World.LingView = true elseif getFlag(6114) == 2 then World.LingView = false end
    if getFlag(6115) == 1 then World.KongMing = true elseif getFlag(6115) == 2 then World.KongMing = false end
end

function MyMod:ToggleMiscSetting(name)
    local GameMain = CS.GameMain.Instance
    local helper = CS.WorldLuaHelper()
    local function handleToggle(currentVal, flagID, nameOn, nameOff)
        local newVal = not currentVal
        World:SetFlag(flagID, newVal and 1 or 2)
        helper:ShowMsgBox(newVal and nameOn or nameOff)
        return newVal
    end
    local displayName = SettingDisplayNames[name] or name
    if name == "QuickWork" then
        GameMain.QuickWork = handleToggle(GameMain.QuickWork, 6100, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "QuickBuild" then
        GameMain.QuickBuild = handleToggle(GameMain.QuickBuild, 6101, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "NoEvent" then
        GameMain.NoEvent = handleToggle(GameMain.NoEvent, 6102, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "NoNeed" then
        GameMain.NoNeed = handleToggle(GameMain.NoNeed, 6104, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "NoDayNight" then
        GameMain.NoDayNight = handleToggle(GameMain.NoDayNight, 6105, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "NoBurning" then
        GameMain.NoBurning = handleToggle(GameMain.NoBurning, 6107, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "CloseAutoSave" then
        GameMain.CloseAutoSave = handleToggle(GameMain.CloseAutoSave, 6108, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "KnowEveryGod" then
        GameMain.KnowEveryGod = handleToggle(GameMain.KnowEveryGod, 6111, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "AllGod" then
        GameMain.AllGod = handleToggle(GameMain.AllGod, 6112, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "NoFog" then
        GameMain.NoFog = handleToggle(GameMain.NoFog, 6113, displayName .. "：已开启", displayName .. "：已关闭"); if GameMain.NoFog then
            self:ShowMap() end
    elseif name == "LingView" then
        World.LingView = handleToggle(World.LingView, 6114, displayName .. "：已开启", displayName .. "：已关闭")
    elseif name == "KongMing" then
        World.KongMing = handleToggle(World.KongMing, 6115, displayName .. "：已开启", displayName .. "：已关闭")
    end
end

function MyMod:SetWeather(name)
    local displayName = WeatherNameMap[name] or name
    World.Weather:BeginWeather(name, true, 0, true)
    CS.WorldLuaHelper():ShowMsgBox("天气已修改为: " .. displayName)
end

function MyMod:ClearWeather()
    World.Weather:ClearAllWeather()
    CS.WorldLuaHelper():ShowMsgBox("已移除全部天气")
end

function MyMod:LearnAllQuenchingMethods(npc)
    if npc == nil then return "错误：NPC对象为空" end
    local validMethods = {
        "BPQuenchingMethods_test1", "BPQuenchingMethods_test2", "BPQuenchingMethods_test3",
        "BPQuenchingMethods_1", "BPQuenchingMethods_1_1", "BPQuenchingMethods_2", "BPQuenchingMethods_3",
        "BPQuenchingMethods_4", "BPQuenchingMethods_5", "BPQuenchingMethods_6", "BPQuenchingMethods_Sp1",
        "BPQuenchingMethods_Sp2", "BPQuenchingMethods_Sp3", "BPQuenchingMethods_ReQuenching"
    }
    local count = 0
    for i, methodId in ipairs(validMethods) do
        npc:AddQuenchingMethod(methodId); count = count + 1
    end
    return "已成功学习 " .. tostring(count) .. " 种官方淬炼之法"
end

function MyMod:UnlockAllSuperParts(npc)
    if npc == nil then return "错误：NPC对象为空" end
    local validParts = {
        "SuperPart_Panda_1", "SuperPart_Panda_2", "SuperPart_Chicken_1", "SuperPart_Chicken_2", "SuperPart_Chicken_3",
        "SuperPart_Cat_1", "SuperPart_Cat_2", "SuperPart_Rabbit_1", "SuperPart_Rabbit_2", "SuperPart_Forg_1",
        "SuperPart_Forg_2", "SuperPart_Wolf_1", "SuperPart_Wolf_2", "SuperPart_Turtle_1", "SuperPart_Human_1",
        "SuperPart_Gong_1_1", "SuperPart_Gong_1_1_1", "SuperPart_Gong_1_2", "SuperPart_Gong_1_3", "SuperPart_Gong_1_4",
        "SuperPart_Gong_1_5", "SuperPart_Gong_1_6", "SuperPart_Gong_1_7", "SuperPart_Gong_1_8", "SuperPart_Gong_1_9",
        "SuperPart_Gong_1_10", "SuperPart_Gong_1_11", "SuperPart_Gong_1_11_1", "SuperPart_Gong_3_1", "SuperPart_Gong_3_2",
        "SuperPart_Gong_3_3", "SuperPart_Gong_3_4", "SuperPart_Gong_3_5", "SuperPart_Gong_3_6", "SuperPart_Gong_3_7",
        "SuperPart_Gong_3_8", "SuperPart_Gong_3_9", "SuperPart_Gong_3_10", "SuperPart_Gong_3_11", "SuperPart_Gong_3_12",
        "SuperPart_Gong_5_1", "SuperPart_Gong_5_1_1", "SuperPart_Gong_5_2", "SuperPart_Gong_5_3", "SuperPart_Gong_5_4",
        "SuperPart_Gong_5_5", "SuperPart_Gong_5_6", "SuperPart_Gong_5_7", "SuperPart_Gong_5_8", "SuperPart_Gong_5_9",
        "SuperPart_Gong_5_10", "SuperPart_Gong_5_11", "SuperPart_Gong_2_1", "SuperPart_Gong_2_1_1", "SuperPart_Gong_2_2",
        "SuperPart_Gong_2_2_1", "SuperPart_Gong_2_3", "SuperPart_Gong_2_4", "SuperPart_Gong_2_4_1", "SuperPart_Gong_2_5",
        "SuperPart_Gong_2_6", "SuperPart_Gong_2_7", "SuperPart_Gong_2_8", "SuperPart_Gong_2_9", "SuperPart_Gong_2_10",
        "SuperPart_Gong_2_11",
        "SuperPart_Tiger_1", "SuperPart_Tiger_2", "SuperPart_Cattle_1", "SuperPart_Cattle_2", "SuperPart_Boar_1",
        "SuperPart_Boar_2", "SuperPart_Bear_1", "SuperPart_Bear_2"
    }
    local count = 0
    for i, partId in ipairs(validParts) do
        npc:UnLockSuperPart(partId); count = count + 1
    end
    return "已通过XML官方ID解锁 " .. tostring(count) .. " 个超级秘体"
end

function MyMod:GetBodyData(npc)
    if npc == nil then
        CS.WorldLuaHelper():ShowMsgBox("错误：无法获取NPC对象\n请确保点击了NPC身上的MOD按钮"); return nil
    end
    local name = npc:GetName() or "无名氏"
    if npc.PropertyMgr == nil then
        CS.WorldLuaHelper():ShowMsgBox("错误：NPC [" .. name .. "] 没有属性组件"); return nil
    end
    if npc.PropertyMgr.Practice == nil then
        CS.WorldLuaHelper():ShowMsgBox("错误：NPC [" .. name .. "] 尚未开启修炼系统\n请选择已开启灵根的角色"); return nil
    end
    local data = npc.PropertyMgr.Practice.BodyPracticeData
    if data == nil then CS.WorldLuaHelper():ShowMsgBox("提示：NPC [" .. name .. "] 未解锁体修系统") end
    return data
end

function MyMod:GetReincarnatorList()
    local list = {}
    local ids = NpcMgr:GetReincarnateIDs()
    local index = 1
    for k, id in pairs(ids) do
        if not SummonedReincarnators[id] then
            local data = NpcMgr:GetReincarnateDataByID(id)
            if data then
                list[index] = { id = id, name = data.LastName .. data.FristName, desc = data.Desc or "" }
                index = index + 1
            end
        end
    end
    return list
end

function MyMod:SummonReincarnatorUI()
    local list = self:GetReincarnatorList()
    if #list == 0 then
        CS.WorldLuaHelper():ShowMsgBox("世间已无轮回者可供招募。"); return
    end
    local displayList = {}
    local idMap = {}
    for i, v in ipairs(list) do
        local displayStr = v.name
        if v.desc ~= "" then displayStr = displayStr .. " (" .. v.desc .. ")" end
        displayList[i] = displayStr; idMap[i] = v.id
    end
    table.insert(displayList, "返回上级")

    local mod = self
    world:ShowStoryBox(
        "环顾四周，你感应到了几位拥有前尘记忆的轮回者...",
        "招募轮回者",
        displayList,
        function(Key)
            local index = Key + 1
            if index == #displayList then
                if mod.currentNpc then
                    local helper = CS.XiaWorld.NpcLuaHelper(mod.currentNpc)
                    helper:TriggerStory("MyMod_CharSummon")
                else
                    me:TriggerStory("MyMod_CharSummon")
                end
                return
            end
            local id = idMap[index]
            mod:SpawnReincarnator(id)
        end
    )
end

function MyMod:SpawnReincarnator(id)
    local npc = CS.XiaWorld.NpcRandomMechine.MakeReincarnateNpc(id)
    if npc == nil then
        CS.WorldLuaHelper():ShowMsgBox("生成失败：该轮回者数据(ID:" .. id .. ")可能不存在");
        return
    end
    CS.XiaWorld.NpcMgr.Instance:AddNpc(npc, Map:RandomBronGrid(), Map, CS.XiaWorld.Fight.g_emFightCamp.Player)
    npc:ChangeRank(CS.XiaWorld.g_emNpcRank.Worker)
    SummonedReincarnators[id] = 1
    CS.WorldLuaHelper():ShowMsgBox("成功招募轮回者：【" .. npc.Name .. "】")
end

function MyMod:SummonWorkers()
    local presets = {
        { display = "招募5名人类外门", race = "Human", count = 5, lvl = 1 },
        { display = "招募10只鸡妖劳力", race = "Chicken", count = 10, lvl = 1 },
        { display = "招募5名牛妖力士", race = "Cattle", count = 5, lvl = 2 },
        { display = "招募5名犬妖斥候", race = "Wolf", count = 5, lvl = 2 },
        { display = "招募1队全族杂兵", race = "Human", count = 20, lvl = 1 },
    }
    local nameList = {}
    for i, v in ipairs(presets) do nameList[i] = v.display end
    table.insert(nameList, "返回上级")

    local mod = self
    local helper = CS.WorldLuaHelper()

    local worldHelper = world or CS.WorldLuaHelper()

    worldHelper:ShowStoryBox("选择需要补充的劳动力:", "快速招募", nameList,
        function(Key)
            local index = Key + 1
            if index == #nameList then
                if mod.currentNpc then
                    local h = CS.XiaWorld.NpcLuaHelper(mod.currentNpc)
                    h:TriggerStory("MyMod_CharSummon")
                else
                    local npcs = Map.Things:GetActiveNpcs()
                    if npcs and npcs.Count > 0 then
                        local h = CS.XiaWorld.NpcLuaHelper(npcs[0])
                        h:TriggerStory("MyMod_CharSummon")
                    else
                        helper:ShowMsgBox("无法返回菜单：未找到有效的NPC对象")
                    end
                end
                return
            end

            -- 正常的招募逻辑
            local p = presets[index]
            for i = 1, p.count do
                Map:AddJoiner(p.race, 1, p.lvl, 0)
            end
            helper:ShowMsgBox("已派遣: " .. p.display)
        end
    )
end

function MyMod:_DoToZhenXian()
    local MyKey = CS.XiaWorld.GlobleDataMgr.Instance:GetUserKey();
    local OldKey = World.UserID;
    if MyKey ~= OldKey then
        World.UserID = CS.XiaWorld.GlobleDataMgr.Instance:GetUserKey();
    end
    World.GameMode = CS.XiaWorld.g_emGameMode.HardCore;
    CS.WorldLuaHelper():ShowMsgBox("已开启真仙模式")
end

function MyMod:_DoSetStackLimit9999()
    local _, MapListDef = CS.XiaWorld.ThingMgr.Instance.m_mapThingDefs:TryGetValue(2);
    local num = 1;
    local localKey = nil;
    local localValue = nil;
    for localKey, localValue in pairs(MapListDef) do
        if localValue ~= nil and localValue.MaxStack ~= nil then
            local bool1 = (localValue.Parent == "DrugBase" or localValue.Parent == "DanBase" or localValue.Parent == "SimpleFoodBase" or localValue.Parent == "Item_SoulCrystalBase" or localValue.Parent == "IngredientBase" or localValue.Parent == "LeftoverMaterialBase" or localValue.Parent == "MeatBase" or localValue.Parent == "MetalBlockBase");
            if bool1 then
                localValue.MaxStack = 9999;
            else
                local bool2 = (localValue.Parent == "RockBlockBase" or localValue.Parent == "WoodBlockBase" or localValue.Parent == "LeatherBase" or localValue.Parent == "MetalBase" or localValue.Parent == "RockBase" or localValue.Parent == "WoodBase" or localValue.Parent == "Item_SpellPaper");
                if bool2 then
                    localValue.MaxStack = 9999;
                end
            end
        end
    end
    CS.WorldLuaHelper():ShowMsgBox("物品堆叠上限已修改为 9999")
end

function MyMod:_DoSetBuildingHP99999()
    local _, MapListDef = CS.XiaWorld.ThingMgr.Instance.m_mapThingDefs:TryGetValue(4);
    local num = 1;
    local localKey = nil;
    local localValue = nil;
    for localKey, localValue in pairs(MapListDef) do
        if localValue ~= nil and localValue.MaxHitPoints ~= nil then
            localValue.MaxHitPoints = 99999;
        end
    end
    local list = ThingMgr:GetThingList(CS.XiaWorld.g_emThingType.Building);
    if list == nil then
        print("MOD版修改器:地图无建筑。")
        return
    end
    for localKey, localValue in pairs(list) do
        if localValue ~= nil and localValue.MaxHp ~= nil then
            localValue:AddHealth(localValue.MaxHp - localValue.Hp);
        end
    end
    CS.WorldLuaHelper():ShowMsgBox("建筑血量已修改为 99999 并已回血")
end

function MyMod:_DoSetBeauty999()
    local _, MapListDef = CS.XiaWorld.ThingMgr.Instance.m_mapThingDefs:TryGetValue(2);
    local num = 1;
    local localKey = nil;
    local localValue = nil;
    for localKey, localValue in pairs(MapListDef) do
        if localValue ~= nil and localValue.Beauty ~= nil then
            localValue.Beauty = 999;
        end
    end
    _, MapListDef = CS.XiaWorld.ThingMgr.Instance.m_mapThingDefs:TryGetValue(3);
    num = 1;
    local localKey = nil;
    local localValue = nil;
    for localKey, localValue in pairs(MapListDef) do
        if localValue ~= nil and localValue.Beauty ~= nil then
            localValue.Beauty = 999;
        end
    end
    _, MapListDef = CS.XiaWorld.ThingMgr.Instance.m_mapThingDefs:TryGetValue(4);
    num = 1;
    local localKey = nil;
    local localValue = nil;
    for localKey, localValue in pairs(MapListDef) do
        if localValue ~= nil and localValue.Beauty ~= nil then
            localValue.Beauty = 999;
        end
    end
    CS.WorldLuaHelper():ShowMsgBox("物品与建筑美观已修改为 999")
end

function MyMod:_DoSetLingRadius9()
    local _, MapListDef = CS.XiaWorld.ThingMgr.Instance.m_mapThingDefs:TryGetValue(2);
    local num = 1;
    local localKey = nil;
    local localValue = nil;
    for localKey, localValue in pairs(MapListDef) do
        if localValue ~= nil and localValue.Ling ~= nil and localValue.Ling.AddionRadius ~= nil then
            localValue.Ling.AddionRadius = 9;
        end
    end
    CS.WorldLuaHelper():ShowMsgBox("物品聚灵范围已修改为 9")
end

function MyMod:_DoSetLingValue999()
    local _, MapListDef = CS.XiaWorld.ThingMgr.Instance.m_mapThingDefs:TryGetValue(2);
    local num = 1;
    local localKey = nil;
    local localValue = nil;
    for localKey, localValue in pairs(MapListDef) do
        if localValue ~= nil and localValue.Ling ~= nil and localValue.Ling.AddionLing ~= nil then
            localValue.Ling.AddionLing = 999;
        end
    end
    CS.WorldLuaHelper():ShowMsgBox("物品聚灵值已修改为 999")
end

-- 招降修士/人形NPC/妖兽
function MyMod:RecruitNpc(npc)
    --  npc 参数实际上是 NpcLuaHelper (me)
    if npc == nil then
        CS.WorldLuaHelper():ShowMsgBox("错误：未选中目标")
        return
    end
    if npc.Camp == g_emFightCamp.Player then
        CS.WorldLuaHelper():ShowMsgBox("该角色已在己方阵营")
        return
    end

    -- 尝试调用阵营转换检查
    -- 如果报错说找不到方法，可以使用 npc.m_Npc:CanChangeCamp()
    local canChange = true
    local reason = ""

    -- 为了兼容性，尝试直接访问底层 NPC 对象的方法
    if npc.m_Npc and not npc.m_Npc:CanChangeCamp() then
        canChange = false
        reason = npc.m_Npc.CannotChangeCampReason or "无法转换阵营"
    elseif npc.CanChangeCamp and not npc:CanChangeCamp() then
        canChange = false
        reason = npc.CannotChangeCampReason or "无法转换阵营"
    end

    if not canChange then
        CS.WorldLuaHelper():ShowMsgBox("无法转换该角色的阵营：" .. reason)
        return
    end

    -- 执行招降
    npc:SetCamp(g_emFightCamp.Player, false)

    if npc:IsDisciple() then
        npc:AddGongBySense()
    end

    -- 获取名字显示提示
    local name = npc.Name or "成功招降"
    CS.WorldLuaHelper():ShowMsgBox("Tips: " .. name)
end

-- 通灵 (必成、无消耗)
function MyMod:GodTongLing()
    local target = self.currentNpc
    if target == nil then
        CS.WorldLuaHelper():ShowMsgBox("错误：未选中目标\n请点击选择物品或建筑")
        return
    end

    -- 检查目标类型 (只支持物品和建筑)
    if target.ThingType ~= g_emThingType.Item and target.ThingType ~= g_emThingType.Building then
        CS.WorldLuaHelper():ShowMsgBox("错误：当前选中的是 NPC，无法通灵\n请点击物品或建筑")
        return
    end

    -- 检查是否曾经通灵失败 (JGBack)
    if target.JGBack == 1 then
        CS.WorldLuaHelper():ShowMsgBox("警告：该对象灵性紊乱 (JGBack)\n正在尝试强制通灵...")
        -- target.JGBack = 0 -- 如果你想强制重置紊乱状态，取消注释这行
    end

    -- 设置通灵参数
    local targetID = target.ID
    local duration = 0 -- 持续时间设为 0 (立即生效)
    local state = 1 -- 状态：通灵中
    local powerValue = 999999999 -- 强度/成功率
    local typeParam = 0
    local casterName = "萌新" -- 施法者名称

    -- 调用底层管理器执行通灵
    if TongLingMgr then
        TongLingMgr:SetItemTongLing(targetID, duration, state, powerValue, typeParam, casterName)
        CS.WorldLuaHelper():ShowMsgBox("【通灵】\n已强制开启灵性！\n成功率：MAX")
    else
        CS.WorldLuaHelper():ShowMsgBox("错误：无法找到通灵管理器 (TongLingMgr)")
    end
end

-- 秘闻制造机功能 (秘闻制造机-红尘众生 移植)

--- [通用辅助函数] ---
function MyMod:Secret_AddSecret(me, id, storyName)
    me:AddSecret(id)
    if storyName then
        me:TriggerStory(storyName)
    end
end

--- [X99: 红尘众生] ---

function MyMod:Secret_X99_ShuDaoBaoLu(me)
    me:DropAwardItem("Item_God_GongAll", 1)
    me:AddMsg("获得：神道宝录")
end

function MyMod:Secret_X99_ShenJiMiJuan(me)
    me:DropAwardItem("Item_GodPractice_MiJuan_1", 1)
    me:DropAwardItem("Item_GodPractice_MiJuan_2", 1)
    me:DropAwardItem("Item_GodPractice_MiJuan_3", 1)
    me:DropAwardItem("Item_GodPractice_MiJuan_4", 1)
    me:DropAwardItem("Item_GodPractice_MiJuan_6", 1)
    me:AddMsg("获得：神迹秘卷(全套)")
end

function MyMod:Secret_X99_IncreaseFaith(me)
    me:AddMsg("[NAME]施展神通，阻止了天灾蔓延。并救助灾民，重新安定。[NAME]之善名广为流传，收获了一些信仰与信徒。此举顺应天心，也为[NAME]带来了一些功德。")
    me:AddFaith(me:RandomInt(1000, 3000))
    me:AddGodPopulation(me:RandomInt(50, 3100))
    me:ModifierProperty("GodPenaltyAddV", -me:RandomInt(3, 8))
    -- 注意：这里没有调用 story:FinishSecret()，由 XML 控制
end

function MyMod:Secret_X99_TaiYuanWuFu(me)
    me:DropAwardItem("Item_Gong12", 1)
    me:AddMsg("获得：太元五符云箓")
end

function MyMod:Secret_X99_Auction(me)
    -- 打开拍卖窗口
    CS.Wnd_TradeAuction.Instance:ShowAuction(me.npcObj)
    me:AddMsg("正在参加拍卖会...")
end

function MyMod:Secret_X99_XingSui(me)
    me:DropAwardItem("Item_God_Guard1", 1)
    me:DropAwardItem("Item_God_Guard2", 1)
    me:DropAwardItem("Item_God_Guard3", 1)
    me:AddMsg("获得：星髓(全套)")
end

function MyMod:Secret_X99_GuDaiMiJuan(me)
    me:DropAwardItem("Item_GodPractice_MiJuan", 1)
    me:AddMsg("获得：古代密卷")
end

function MyMod:Secret_X99_AuctionPaper(me)
    me:DropAwardItem("Item_AuctionPaper", 1)
    me:AddMsg("获得：拍卖会邀请函")
end

function MyMod:Secret_X99_ShenSheLi(me)
    me:DropAwardItem("Item_XianBoneBall", 1)
    me:AddMsg("获得：神舍利")
end

function MyMod:Secret_X99_SmallUniverse(me)
    me:AddMsg("[NAME]以太一门解印之法打开此物的封印，发现其中封印有一块奇特的晶体和一本名为《太一秘典》的书册。")
    me:DropAwardItem("Item_Wonder_QianKunLingJing", 1)
    me:DropAwardItem("Item_TaiYiMiDian", 1)
    me:DropAwardItem("Item_StarEssence", 2)
    me:DropAwardItem("Item_ParasolWood", 2)
    me:DropAwardItem("Item_SilverBlock1", 2)
    me:DropAwardItem("Item_CopperBlock1", 2)
    me:DropAwardItem("Item_SkyStoneBlock", 2)
    me:DropAwardItem("Item_LingStone", 550)
    me:AddMsg("获得：小乾坤界大礼包")
end

--- [X97: 呼唤] ---

function MyMod:Secret_X97_RandomGong(me)
    WorldLua:UnlockRandomGong(4)
    me:AddMsg("已随机学会一门功法")
end

function MyMod:Secret_X97_AddDisciples(me)
    me:AddJoiners(1, 10, 0, 10, 10, 10, 10)
    me:AddMsg("已增加10名弟子")
end

function MyMod:Secret_X97_AllGong(me)
    local gongs = {
        "Gong_1_Shui", "Gong_4_None", "Gong_2_Mu", "Gong_3_Jin", "Gong_5_Tu",
        "Gong_6_Huo", "Gong_7_Huo", "Gong_8_Jin", "Gong_9_Mu", "Gong_10_Huo",
        "Gong_11_Tu", "Gong_12_None", "God_Gong_1", "God_Gong_2", "God_Gong_3"
    }
    for i, id in ipairs(gongs) do
        me:UnLockGong(id)
    end
    me:AddMsg("已解锁无上秘法大全")
end

--- [X1: 醍醐灌顶] ---

function MyMod:Secret_X1_FiveLing(me)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Ling_Jin", true)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Ling_Mu", true)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Ling_Shui", true)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Ling_Huo", true)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Ling_Tu", true)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Sha_Jin", true)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Sha_Mu", true)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Sha_Shui", true)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Sha_Huo", true)
    me:LearnEsoteric("Esoterica_LingZhi_MiFa_Sha_Tu", true)
    me:AddMsg("成功灌顶：五灵入心")
end

function MyMod:Secret_X1_LingXiFenShen(me)
    me:LearnEsoteric("Magic_KongZhi1", true)
    me:LearnEsoteric("Magic_FenShenZhiShu", true)
    me:AddMsg("成功灌顶：灵犀分神")
end

function MyMod:Secret_X1_SoulCrystal(me)
    me:LearnEsoteric("Magic_SoulCrystalYouPowerUp", true)
    me:LearnEsoteric("Magic_SoulCrystalLingPowerUp", true)
    me:AddMsg("成功灌顶：幽粹灵粹")
end

function MyMod:Secret_X1_HuaShang(me)
    me:LearnEsoteric("Magic_Healing_Damage_1", true)
    me:LearnEsoteric("Magic_BuildBody_1", true)
    me:AddMsg("成功灌顶：化伤再造")
end

--- [X2: 闭关修炼] ---

function MyMod:Secret_X2_Practice(me)
    me:AddMsg("[NAME]觉得此地环境十分适合自己修炼，在此地修行了一段时间，竟然解开了几个困扰自己的修行难关，修为大进")
    me:AddPracticeResource("Stage", 200 * me:GetGLevel() * me:GetGLevel() * me:GetGLevel())
    me:AddMsg("闭关修炼成功，修为大进")
end

function MyMod:Secret_X2_TaoYuan(me)
    me:AddMsg("[NAME]尝试炼化天道本源，也许是机缘所致，竟然有惊无险的完成了炼化。")
    local nC = me:GetFlag(84)
    me:SetFlag(84, nC + 1)
    local nV = math.floor(math.max(0, (1 - nC * 0.15)) * me:RandomInt(10, 30))
    me:ModifierProperty("AbilityLvAddV", -nV)
    me:AddMsg("[NAME]因此得以窥视部分天道，大有所获。")
    me:AddMsg(string.format("[NAME]的道行降低了%s点。", tostring(nV)))
end

function MyMod:Secret_X2_WuWu(me)
    local nR = me:RandomInt(0, 11)
    me:AddMsg("[NAME]虽然听的似懂非懂，但依然大有所获。")
    me:AddTreeExp(me:GetGLevel() * 1000)
    me:AddMsg("[NAME]渐渐听得入迷，条条玄妙流淌中大有参悟。")
    me:AddTreeExp(me:GetGLevel() * 4000)
    me:AddMsg("[NAME]从玄妙的声音中竟然领悟出一套秘法。")
    me:DropRandomItem("Esoterica")
    local nR2 = me:RandomInt(4, 4 + me:GetIntelligence() + me:GetLuck())
    me:AddMsg("[NAME]听得仙人讲法，竟然福至心灵的领悟到一丝偷天机的法门。")
    me:AddMsg(string.format("[NAME]道行降低了%s点。", tostring(nR2)))
    me:ModifierProperty("AbilityLvAddV", -nR2)
end

function MyMod:Secret_X2_TianDi(me)
    local nR = me:RandomInt(1, 15)
    local sN = me:ParseNpcStory("[NAME]在[time]时，突然感到元神中一股暖流涌出。[NAME]连忙运转功法，元神竟然自然而然的分化出一道分神！可谓功到自然成。")
    me:AddMsg(sN)
    me:AddMemery(sN)
    me:SetFlag(86, me:GetFlag(86) + 1)
    me:DivideGodSoul(true, 1)
end

--- [X16: 大包物品] ---
-- 注意：为避免 Lua 中调用 story.ItemCache 报错，这里替换为了具体的掉落物逻辑

function MyMod:Secret_16_StoneLottery(me)
    local nR = me:RandomInt(1, 24)
    local tIL = { "Wood", "Rock", "Metal", "Weapon" }
    if nR <= 4 then
        me:AddMsg("[NAME]打开石匣，发现其中装有一瓶丹药。")
        me:DropAwardItem("Item_Dan_ExtremeLofty", 1) -- 替换为造化神丹
    elseif nR <= 8 then
        me:AddMsg("[NAME]打开石匣，发现其中藏有一些珍贵的材料。")
        me:DropAwardItem("Item_DarksteelBlock", 1)
    elseif nR <= 12 then
        me:AddMsg("[NAME]打开石匣，发现其中藏有一件古代奇珍，竟然可以镇压风水。")
        me:DropRandomItem(tIL[me:RandomInt(1, #tIL + 1)], 7, 11, true)
    elseif nR <= 15 then
        me:AddMsg("[NAME]打开石匣，竟然在其中发现一本书册。")
        me:DropRandomItem("Esoterica")
    elseif nR <= 18 then
        me:AddMsg("[NAME]打开石匣，竟然在其中发现一门神通。")
        me:DropRandomItem("Esoterica")
    else
        if world:IsGongUnLocked("Gong_5_Tu") == false then
            me:AddMsg("[NAME]打开石匣，瞬间一道七彩光华直冲云霄，这平凡无奇的石匣中竟然藏有一本上古失传的功法传承。")
            me:UnLockGong("Gong_5_Tu")
        else
            me:AddMsg("[NAME]打开石匣，竟然在其中发现一门神通。")
            me:DropRandomItem("Esoterica")
        end
    end
end

function MyMod:Secret_16_MasterLottery(me)
    local tItem = { "Item_SpellPaper", "Item_Dice", "Item_SmallBell", "Item_Bracelet", "Item_Handkerchief",
        "Item_PerfumeBag", "Item_Other_PuppetTest", "Item_WeaponBow", "Item_WeaponKnife", "Item_WeaponLance",
        "Item_WeaponSword", "Item_WeaponHalbert", "Item_WeaponAxeRing", "Item_Umbrella", "Item_SysAcupuncture",
        "Item_FunChess", "Item_FunMusic", "Item_FunPoem", "Item_FunPainting", "Item_Shit" }
    local nT = me:RandomInt(1, #tItem + 1)
    me:DropFabao(0, tItem[nT], "Item_Other_BuZhiMing", "", "祖师自天界赐下的神物。", 1, 12)
    me:AddMsg("获得：祖师之赐")
end

function MyMod:Secret_16_FiveRoots(me)
    me:DropAwardItem("Item_JinEssence", 1)
    me:DropAwardItem("Item_MuEssence", 1)
    me:DropAwardItem("Item_ShuiEssence", 1)
    me:DropAwardItem("Item_HuoEssence", 1)
    me:DropAwardItem("Item_TuEssence", 1)
    me:AddMsg("获得：五行灵根")
end

function MyMod:Secret_16_FengGift(me)
    me:DropAwardItem("Item_FengEgg", 1)
    me:DropAwardItem("Item_Boss_Fenghuangneidan", 1)
    me:DropAwardItem("Item_Boss_Fenghuanghuoyu", 1)
    me:DropAwardItem("Item_BossFeng_HuoYu", 100)
    me:DropAwardItem("Item_BossFeng_GangYu", 100)
    me:DropAwardItem("Item_BossFeng_TouYu", 100)
    me:DropAwardItem("Item_BossFeng_WeiYu", 100)
    me:DropAwardItem("Item_BossFeng_Gu", 100)
    me:DropAwardItem("Item_BossFeng_HongYu", 100)
    me:DropAwardItem("Item_BossFeng_Meat", 1000)
    me:DropAwardItem("Item_BossFeng_FengYin", 10)
    me:AddMsg("获得：凤凰大礼包")
end

function MyMod:Secret_16_LongGift(me)
    me:DropAwardItem("Item_LongEgg", 1)
    me:DropAwardItem("Item_DragonScale", 100)
    me:DropAwardItem("Item_BossLong_Jiao", 100)
    me:DropAwardItem("Item_BossLong_Zhua", 100)
    me:DropAwardItem("Item_BossLong_Lin", 100)
    me:DropAwardItem("Item_BossLong_NiLin", 100)
    me:DropAwardItem("Item_BossLong_Jing", 100)
    me:DropAwardItem("Item_BossLong_Meat", 100)
    me:AddMsg("获得：蛟龙大礼包")
end

function MyMod:Secret_16_ZhuLongGift(me)
    me:DropAwardItem("Item_BossZhuLong_BaiLin", 1)
    me:DropAwardItem("Item_BossZhuLong_HeiLin", 100)
    me:DropAwardItem("Item_BossZhuLong_Eye", 100)
    me:DropAwardItem("Item_BossZhuLong_TianLin", 100)
    me:DropAwardItem("Item_BossZhuLong_LongYu", 100)
    me:DropAwardItem("Item_BossZhuLong_Meat", 1000)
    me:DropAwardItem("Item_BossZhuLong_FengYin", 100)
    me:AddMsg("获得：烛龙大礼包")
end

function MyMod:Secret_16_SpringFestival(me)
    me:AddMsg("[NAME]打量四周，发现自己的元神正处在一个奇异的房间里...")
    me:AddMsg("原来此地名叫“华夏国”，正处在一个名叫“春节”的庆典中。")
    world:SetWorldFlag(39, 1)
    -- 尝试触发原版剧情，如果原版剧情文件存在则触发，否则模拟奖励
    local hasStory = pcall(function() me:TriggerStory("Secrets_YiJieKaiQi11") end)

    me:AddMsg("[NAME]沉浸在这个异世界的节日气氛中...")
    world:SetWorldFlag(39, 2)
    pcall(function() me:TriggerStory("Secrets_YiJieKaiQi11") end)

    me:AddMsg("[NAME]将所见所闻记录于书册之上，带回了门派。")
    me:AddTreeExp(15000)
    me:DropEsoteric("SpellEsoterica_6")
end

function MyMod:Secret_16_NationalDay(me)
    me:AddMsg("[NAME]运转元神升空而起，打量四周，发现自己正身处一座巨大的凡人城市之上...")
    world:SetWorldFlag(87, 1)
    pcall(function() me:TriggerStory("Secrets_YiJieKaiQi21") end)

    me:AddMsg("[NAME]大感兴趣，便以读心之法收集城中居民的信息...")
    world:SetWorldFlag(87, 2)
    pcall(function() me:TriggerStory("Secrets_YiJieKaiQi21") end)

    me:AddMsg("[NAME]将近日所读之册以神念转录，带回了门派。")
    me:AddTreeExp(50000)
    me:DropEsoteric("Other_Esoterica_YanHuangTongShi")
end

function MyMod:Secret_16_DropItems(me)
    me:DropAwardItem("Item_StrangeMush", 1)
    me:DropAwardItem("Item_WinterWarm", 100)
    me:DropAwardItem("Item_SummerHerb", 100)
    me:DropAwardItem("Item_OldSchool_Letter", 1)
    me:DropAwardItem("Item_Dan_LingYuanZhong", 100)
    me:AddMsg("获得：奇怪的蘑菇等")
end

function MyMod:Secret_16_Array(me)
    local items = {
        "Item_MiBao_ZhuXianZhenTu", "Item_MiBao_QiXingZhenTu", "Item_MiBao_TianDiWuFangZhenTu",
        "Item_MiBao_LiuYuZhenTu", "Item_MiBao_LongXingZhenTu", "Item_MiBao_FengHunZhenTu",
        "Item_MiBao_YinYangZhenTu", "Item_MiBao_SanYinZhenTu", "Item_MiBao_BaMenZhenTu",
        "Item_MiBao_ShenMuZhenTu", "Item_MiBao_WuYueZhenTu"
    }
    for i, id in ipairs(items) do
        me:DropAwardItem(id, 1)
    end
    me:AddMsg("获得：阵图大合集")
end

function MyMod:Secret_16_BuildingCores(me)
    local items = {
        "Item_Wonder_BaBaoGongDe", "Item_Wonder_WanDaoZunFaZuo", "Item_Wonder_QiQingQingTongShu",
        "Item_Wonder_ZhouTianXingDouPan", "Item_Wonder_WuLongXuanJinTa", "Item_Wonder_ShuShanJianChi",
        "Item_Wonder_LingYuFeng", "Item_Wonder_WanGuXieFaTan", "Item_Wonder_XuanCiTianKeng",
        "Item_Wonder_QiShaShenBei", "Item_Wonder_XuanYinShengQuan"
    }
    for i, id in ipairs(items) do
        me:DropAwardItem(id, 1)
    end
    me:AddMsg("获得：镇派建筑核心")
end

function MyMod:Secret_16_Treasures(me)
    local items = {
        "Item_MiBao_WuDuZhuXianSword", "Item_MiBao_BaiLingZhanXianSword", "Item_MiBao_ShiErShaShenMoLingSha",
        "Item_MiBao_TianMoHuaXueShenDao", "Item_MiBao_YinHunZhu", "Item_MiBao_JiuTianYuanYangChi",
        "Item_MiBao_LongXinYinYangGui", "Item_MiBao_DaiShenZhu", "Item_MiBao_QiJueShenZhen",
        "Item_MiBao_XiXingShenSuo", "Item_MiBao_TaiYiFenGuangJian", "Item_MiBao_WuqiLeiFu",
        "Item_MiBao_JinFabao", "Item_MiBao_MuFabao", "Item_MiBao_ShuiFabao", "Item_MiBao_HuoFabao",
        "Item_MiBao_TuFabao", "Item_MiBao_JinLianShenZuo", "Item_MiBao_TunLingShenJian",
        "Item_MiBao_ShenNongDing", "Item_MiBao_QingNingFeiYu", "Item_MiBao_YuanShenXinJian",
        "Item_MiBao_ZhuXianJian", "Item_MiBao_LuXianJian", "Item_MiBao_XianXianJian", "Item_MiBao_JueXianJian",
        "Item_MiBao_TianLangDing", "Item_MiBao_TianShu", "Item_MiBao_TianQuan", "Item_MiBao_TianJi",
        "Item_MiBao_TianXuan", "Item_MiBao_YuHeng", "Item_MiBao_KaiYang", "Item_MiBao_YaoGuang",
        "Item_MiBao_KuiHuaShenJian"
    }
    for i, id in ipairs(items) do
        me:DropAwardItem(id, 1)
    end
    me:AddMsg("获得：秘宝")
end

function MyMod:Secret_16_LingMai(me)
    me:DropAwardItem("Item_Dan_LingYuanZhong", 10)
    me:AddMsg("获得：灵脉衍生")
end

--- [X17: 镇派建筑解锁] ---

-- 解锁全部建筑 (核心答案)
function MyMod:Secret_17_UnlockAll(me)
    local buildings = {
        -- 11个门派核心建筑
        "Building_BaBaoGongDe_Our", "Building_WanDaoZunFaZuo_Our", "Building_QiQingQingTongShu_Our",
        "Building_ZhouTianXingDouPan_Our", "Building_WuLongXuanJinTa_Our", "Building_ShuShanJianChi_Our",
        "Building_LingYuFeng_Our", "Building_WanGuXieFaTan_Our", "Building_XuanCiTianKeng_Our",
        "Building_QiShaShenBei_Our", "Building_XuanYinShengQuan_Our",
        -- 丹霞洞天子建筑
        "Building_QiShi1", "Building_QiShi2", "Building_QiShi3", "Building_QiShi4", "Building_QiShi5", "Building_QiShi6",
        "Building_ShuiZhongQiShi1", "Building_ShuiZhongQiShi2", "Building_ShuiZhongQiShi3", "Building_ShuiZhongQiShi4",
        "Building_ShuiZhongQiShi5", "Building_ShuiZhongQiShi6",
        "Building_LingShu1", "Building_LingShu2", "Building_LingShu3", "Building_LingShu4", "Building_LingShu5",
        "Building_LingShu6",
        "Building_LingDiShuiChi",
        -- 昆仑宫子建筑
        "Building_LianFaTan"
    }
    for i, id in ipairs(buildings) do
        world:UnlockBuilding(id)
    end
    CS.WorldLuaHelper():ShowMsgBox("【解锁成功】\n已解锁全部镇派建筑核心及子建筑")
end

-- 为每个门派单独编写的Lua函数，方便XML调用 (也可以用通用函数)
function MyMod:Secret_17_UnlockDongXia(me)
    local ids = {
        "Building_BaBaoGongDe_Our", "Building_QiShi1", "Building_QiShi2", "Building_QiShi3", "Building_QiShi4",
        "Building_QiShi5", "Building_QiShi6",
        "Building_ShuiZhongQiShi1", "Building_ShuiZhongQiShi2", "Building_ShuiZhongQiShi3", "Building_ShuiZhongQiShi4",
        "Building_ShuiZhongQiShi5", "Building_ShuiZhongQiShi6",
        "Building_LingShu1", "Building_LingShu2", "Building_LingShu3", "Building_LingShu4", "Building_LingShu5",
        "Building_LingShu6",
        "Building_LingDiShuiChi"
    }
    for i, id in ipairs(ids) do world:UnlockBuilding(id) end
    me:AddMsg("已解锁：丹霞洞天")
end

function MyMod:Secret_17_UnlockKunLun(me)
    world:UnlockBuilding("Building_WanDaoZunFaZuo_Our")
    world:UnlockBuilding("Building_LianFaTan")
    me:AddMsg("已解锁：昆仑宫")
end

function MyMod:Secret_17_UnlockJiTian(me)
    world:UnlockBuilding("Building_QiQingQingTongShu_Our")
    me:AddMsg("已解锁：极天宫")
end

function MyMod:Secret_17_UnlockZiXiao(me)
    world:UnlockBuilding("Building_ZhouTianXingDouPan_Our")
    me:AddMsg("已解锁：紫霄宗")
end

function MyMod:Secret_17_UnlockZhengYi(me)
    world:UnlockBuilding("Building_WuLongXuanJinTa_Our")
    me:AddMsg("已解锁：正一道")
end

function MyMod:Secret_17_UnlockQingLian(me)
    world:UnlockBuilding("Building_ShuShanJianChi_Our")
    me:AddMsg("已解锁：青莲剑宗")
end

function MyMod:Secret_17_UnlockQiXia(me)
    world:UnlockBuilding("Building_LingYuFeng_Our")
    me:AddMsg("已解锁：栖霞洞天")
end

function MyMod:Secret_17_UnlockBaiMan(me)
    world:UnlockBuilding("Building_WanGuXieFaTan_Our")
    me:AddMsg("已解锁：百蛮山")
end

function MyMod:Secret_17_UnlockQiQianWu(me)
    world:UnlockBuilding("Building_XuanCiTianKeng_Our")
    me:AddMsg("已解锁：七仟坞")
end

function MyMod:Secret_17_UnlockQiSha(me)
    world:UnlockBuilding("Building_QiShaShenBei_Our")
    me:AddMsg("已解锁：七杀魔宫")
end

function MyMod:Secret_17_UnlockHeHuan(me)
    world:UnlockBuilding("Building_XuanYinShengQuan_Our")
    me:AddMsg("已解锁：合欢派")
end

-- 物品列表
function MyMod:ItemAdd_OpenItemList(me, categoryId, page)
    local items = self.ItemCache[categoryId] or {}
    local totalItems = #items


    if totalItems == 0 then
        CS.WorldLuaHelper():ShowMsgBox("该分类下没有找到匹配的物品")
        if me and me.TriggerStory then me:TriggerStory("MyMod_ItemAdd") end
        return
    end

    local pageSize = 30
    local totalPages = math.ceil(totalItems / pageSize)
    if page < 1 then page = 1 end
    if page > totalPages then page = totalPages end

    local displayList = {}
    local idMap = {}

    local startIdx = (page - 1) * pageSize
    for i = 1, pageSize do
        local itemIdx = startIdx + i
        if itemIdx <= totalItems then
            local it = items[itemIdx]
            local countStr = ""
            if it.count == 1 then
                -- countStr = ""
            else
                countStr = "(x" .. it.count .. ")"
            end

            -- 显示：物品名 + 数量提示
            table.insert(displayList, it.name .. " " .. countStr)
            -- 映射：点击 -> 添加物品
            table.insert(idMap, #displayList, { type = "item", id = it.id, count = it.count })
        end
    end

    if page < totalPages then
        table.insert(displayList, ">>> 下一页 (" .. page + 1 .. "/" .. totalPages .. ")")
        table.insert(idMap, #displayList, { type = "page_next", cat = categoryId, p = page + 1 })
    end

    if page > 1 then
        table.insert(displayList, ">>> 上一页 (" .. page - 1 .. "/" .. totalPages .. ")")
        table.insert(idMap, #displayList, { type = "page_prev", cat = categoryId, p = page - 1 })
    end

    table.insert(displayList, "返回分类")
    table.insert(idMap, #displayList, { type = "back" })

    local mod = self
    local catName = categoryId
    for _, v in ipairs(ItemCategories) do
        if v.id == categoryId then
            catName = v.name; break
        end
    end

    world:ShowStoryBox(
        "请选择物品 (" .. catName .. " 页 " .. page .. "/" .. totalPages .. ")",
        "添加物品",
        displayList,
        function(Key)
            local index = Key + 1
            local action = idMap[index]

            if action == nil then return end

            if action.type == "item" then
                mod:ItemAdd_GiveStack(me, action.id, action.count)
                mod:ItemAdd_OpenItemList(me, categoryId, page)
            elseif action.type == "page_next" then
                mod:ItemAdd_OpenItemList(me, action.cat, action.p)
            elseif action.type == "page_prev" then
                mod:ItemAdd_OpenItemList(me, action.cat, action.p)
            elseif action.type == "back" then
                if me and me.TriggerStory then
                    me:TriggerStory("MyMod_ItemAdd")
                end
            end
        end
    )
end

function MyMod:ItemAdd_GiveStack(me, itemId, count)
    if not me then return end
    if not itemId then return end

    me:DropAwardItem(itemId, count)

    local name = itemNameMap[itemId] or itemId
    CS.WorldLuaHelper():ShowMsgBox("已添加: " .. name .. " x" .. tostring(count))
end

-- 人物管理功能移植 (来自 MapStory_修改器_人物.txt)

-- [1. 基本属性模块]
function MyMod:AddTreeExp_1000000(me)
    if not me then return end
    me:AddTreeExp(1000000)
    me:AddMsg("参悟增加了1000000")
end

function MyMod:AddTreeExp_100000000(me)
    if not me then return end
    me:AddTreeExp(100000000)
    me:AddMsg("参悟增加了100000000")
end

function MyMod:AddPenalty_GongDe(me)
    if not me then return end
    me:AddPenalty(-10)
    me:AddMsg("功德增加了10")
end

function MyMod:AddPenalty_TianQian(me)
    if not me then return end
    me:AddPenalty(10)
    me:AddMsg("天谴增加了10")
end

function MyMod:AddAbilityLv(me)
    if not me then return end
    me:ModifierProperty("AbilityLvAddV", 100)
    me:AddMsg("[NAME]的道行增加了100")
end

function MyMod:AddAbilityLv1(me)
    if not me then return end
    me:ModifierProperty("AbilityLvAddV", 1000)
    me:AddMsg("[NAME]的道行增加了1000")
end

function MyMod:SubAbilityLv(me)
    if not me then return end
    me:ModifierProperty("AbilityLvAddV", -100)
    me:AddMsg("[NAME]的道行减少了100")
end

function MyMod:SubAbilityLv1(me)
    if not me then return end
    me:ModifierProperty("AbilityLvAddV", -1000)
    me:AddMsg("[NAME]的道行减少了1000")
end

function MyMod:AddMaxAge(me)
    if not me then return end
    me:ModifierProperty("MaxAge", 100)
    me:AddMsg("[NAME]的寿命增加了100")
end

function MyMod:AddMaxAge1(me)
    if not me then return end
    me:ModifierProperty("MaxAge", 1000)
    me:AddMsg("[NAME]的寿命增加了1000")
end

function MyMod:SubMaxAge(me)
    if not me then return end
    me:ModifierProperty("MaxAge", -100)
    me:AddMsg("[NAME]的寿命减少了100")
end

function MyMod:SubMaxAge1(me)
    if not me then return end
    me:ModifierProperty("MaxAge", -1000)
    me:AddMsg("[NAME]的寿命减少了1000")
end

-- [2. 神修属性模块]
function MyMod:AddFaith_1000000(me)
    if not me then return end
    me:AddFaith(1000000)
    me:AddMsg("信仰增加了1000000")
end

function MyMod:AddFaith_100000000(me)
    if not me then return end
    me:AddFaith(100000000)
    me:AddMsg("信仰增加了100000000")
end

function MyMod:AddGodPopulation_1000(me)
    if not me then return end
    me:AddGodPopulation(1000)
    me:AddMsg("信徒增加了1000")
end

function MyMod:AddGodPopulation_10000(me)
    if not me then return end
    me:AddGodPopulation(10000)
    me:AddMsg("信徒增加了10000")
end

function MyMod:AddGodPopulation_100000(me)
    if not me then return end
    me:AddGodPopulation(100000)
    me:AddMsg("信徒增加了100000")
end

function MyMod:SubGodPopulation_1000(me)
    if not me then return end
    me:AddGodPopulation(-1000)
    me:AddMsg("信徒减少了1000")
end

function MyMod:SubGodPopulation_10000(me)
    if not me then return end
    me:AddGodPopulation(-10000)
    me:AddMsg("信徒减少了10000")
end

function MyMod:SubGodPopulation_100000(me)
    if not me then return end
    me:AddGodPopulation(-100000)
    me:AddMsg("信徒减少了100000")
end

function MyMod:Shen()
    local SpNpcMgr = CS.XiaWorld.SpNpcMgr.Instance
    local map = CS.XiaWorld.World.Instance.map
    local targetNpc = self.currentNpc

    if not targetNpc then
        CS.WorldLuaHelper():ShowMsgBox("错误：未选中目标\n请点击选中一个 NPC")
        return
    end
    if targetNpc.ThingType ~= CS.XiaWorld.g_emThingType.Npc then
        CS.WorldLuaHelper():ShowMsgBox("错误：当前选中的不是 NPC")
        return
    end

    local info = SpNpcMgr:RandomSpNpcInfo()
    info.GType = 0

    local transformedBoss = SpNpcMgr:CreateSpNpc(targetNpc, map, info, 0, 0, 1.0)

    if transformedBoss then
        local bossHelper = CS.XiaWorld.NpcLuaHelper(transformedBoss)

        --- 【神修功法列表】 ---
        local godGongs = {
            "God_Gong_1", -- 九天
            "God_Gong_2", -- 诸天
            "God_Gong_3"  -- 幽冥
        }


        local randIndex = math.random(1, #godGongs)
        local mainGong = godGongs[randIndex]

        if transformedBoss.PropertyMgr and transformedBoss.PropertyMgr.Practice then
            transformedBoss.PropertyMgr.Practice:Up2Disciple(mainGong, 12)
        end


        local SchoolMgr = CS.XiaWorld.SchoolMgr.Instance
        for i, gongId in ipairs(godGongs) do
            --SchoolMgr:UnLockGong(gongId)
            transformedBoss.PropertyMgr.Practice:AddGong(gongId)
        end

        local name = transformedBoss:GetName() or "未命名"
        CS.WorldLuaHelper():ShowMsgBox("【神修大能】\n" .. name .. "\n已晋升！\n\n随机主修：" .. mainGong)
        transformedBoss:AddMsg("神光护体，万法不侵！[NAME]已证神道果位！")
    else
        CS.WorldLuaHelper():ShowMsgBox("转化失败")
    end
end

function MyMod:Ti()
    local SpNpcMgr = CS.XiaWorld.SpNpcMgr.Instance
    local map = CS.XiaWorld.World.Instance.map
    local targetNpc = self.currentNpc

    if not targetNpc then
        CS.WorldLuaHelper():ShowMsgBox("错误：未选中目标\n请点击选中一个 NPC")
        return
    end
    if targetNpc.ThingType ~= CS.XiaWorld.g_emThingType.Npc then
        CS.WorldLuaHelper():ShowMsgBox("错误：当前选中的不是 NPC")
        return
    end


    local info = SpNpcMgr:RandomSpNpcInfo()
    info.GType = 2

    local transformedBoss = SpNpcMgr:CreateSpNpc(targetNpc, map, info, 0, 0, 1.0)

    if transformedBoss then
        local bossHelper = CS.XiaWorld.NpcLuaHelper(transformedBoss)

        --- 【体修功法列表】 ---
        local bodyGongs = {
            "Body_Gong_1", -- 形意
            "Body_Gong_2", -- 金身
            "Body_Gong_3", -- 圣体
            "Body_Gong_5"  -- 邪体
        }


        local randIndex = math.random(1, #bodyGongs)
        local mainGong = bodyGongs[randIndex]

        if transformedBoss.PropertyMgr and transformedBoss.PropertyMgr.Practice then
            transformedBoss.PropertyMgr.Practice:Up2Disciple(mainGong, 12)
        end

        local SchoolMgr = CS.XiaWorld.SchoolMgr.Instance
        for i, gongId in ipairs(bodyGongs) do
            --SchoolMgr:UnLockGong(gongId)
            transformedBoss.PropertyMgr.Practice:AddGong(gongId)
        end

        local name = transformedBoss:GetName() or "未命名"
        CS.WorldLuaHelper():ShowMsgBox("【体修大能】\n" .. name .. "\n已晋升！\n\n随机主修：" .. mainGong)
        transformedBoss:AddMsg("[NAME]炼体大成，身若金刚，力拔山河！")
    else
        CS.WorldLuaHelper():ShowMsgBox("转化失败")
    end
end

-- ================= [法修大能：13本无上] =================
function MyMod:Dao()
    local SpNpcMgr = CS.XiaWorld.SpNpcMgr.Instance
    local map = CS.XiaWorld.World.Instance.map
    local targetNpc = self.currentNpc

    if not targetNpc then
        CS.WorldLuaHelper():ShowMsgBox("错误：未选中目标\n请点击选中一个 NPC")
        return
    end
    if targetNpc.ThingType ~= CS.XiaWorld.g_emThingType.Npc then
        CS.WorldLuaHelper():ShowMsgBox("错误：当前选中的不是 NPC")
        return
    end


    local info = SpNpcMgr:RandomSpNpcInfo()
    info.GType = 0

    local transformedBoss = SpNpcMgr:CreateSpNpc(targetNpc, map, info, 0, 0, 1.0)

    if transformedBoss then
        local bossHelper = CS.XiaWorld.NpcLuaHelper(transformedBoss)

        --- 【法修功法列表：12本无上】 ---
        local daoGongs = {
            "Gong_1_Shui",  -- 太和
            "Gong_2_Mu",    -- 多宝
            "Gong_3_Jin",   -- 七杀
            "Gong_4_None",  -- 玉清
            "Gong_5_Tu",    -- 偷天
            "Gong_6_Huo",   -- 九转
            "Gong_7_Huo",   -- 太上
            "Gong_8_Jin",   -- 北斗
            "Gong_9_Mu",    -- 长生
            "Gong_10_Huo",  -- 三阳
            "Gong_11_Tu",   -- 葵花
            "Gong_12_None", -- 符修
            "Gong_13_None"  --玄天真武两仪妙道
        }


        local randIndex = math.random(1, #daoGongs)
        local mainGong = daoGongs[randIndex]

        if transformedBoss.PropertyMgr and transformedBoss.PropertyMgr.Practice then
            transformedBoss.PropertyMgr.Practice:Up2Disciple(mainGong, 13)
        end

        local SchoolMgr = CS.XiaWorld.SchoolMgr.Instance
        for i, gongId in ipairs(daoGongs) do
            --SchoolMgr:UnLockGong(gongId)
            transformedBoss.PropertyMgr.Practice:AddGong(gongId)
        end

        local name = transformedBoss:GetName() or "未命名"
        CS.WorldLuaHelper():ShowMsgBox("【道修大能】\n" .. name .. "\n已晋升！\n\n随机主修：" .. mainGong)
        transformedBoss:AddMsg("[NAME]顿悟天地至理，修得无上大道！")
    else
        CS.WorldLuaHelper():ShowMsgBox("转化失败")
    end
end

-- 存档/读档/不建议动让它好好在这里养老吧
function MyMod:OnSave()
    local tbSave = { ["SummonedReincarnators"] = SummonedReincarnators }
    return tbSave
end

function MyMod:OnLoad(tbLoad)
    if tbLoad ~= nil then
        if tbLoad["SummonedReincarnators"] ~= nil then
            SummonedReincarnators = tbLoad["SummonedReincarnators"]
        end
    end
end
