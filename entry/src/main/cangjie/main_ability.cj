package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.ability.*
internal import ohos.window.WindowStage

// 定义Global类
public class Global {
    public static var _abilityContext: Option<UIAbilityContext> = None
    public static var windowStage: Option<WindowStage> = None
    public static prop abilityContext: UIAbilityContext {
        get() {
            Global._abilityContext.getOrThrow()
        }
    }

    public static func getAbilityContext() {
        _abilityContext.getOrThrow()
    }

    public static func getCurrentStageContext() {
        getStageContext(getAbilityContext())
    }

    public static func getWindowStage() {
        windowStage.getOrThrow()
    }
}

class MainAbility <: UIAbility {
    public init() {
        super()
        registerSelf()
    }

    public override func onCreate(want: Want, launchParam: LaunchParam): Unit {
        AppLog.info("MainAbility OnCreated.${want.abilityName}")
        match (launchParam.launchReason) {
            case LaunchReason.START_ABILITY => AppLog.info("START_ABILITY")
            case _ => ()
        }
    }

    public override func onWindowStageCreate(windowStage: WindowStage): Unit {
        AppLog.info("MainAbility onWindowStageCreate.")
        Global._abilityContext = this.context // 获取应用上下文
        windowStage.loadContent("EntryView")
    }
}
