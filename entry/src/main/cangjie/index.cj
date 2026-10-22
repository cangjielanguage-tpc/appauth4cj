package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.router.Router

@Entry
@Component
class EntryView {
    func build() {
        Column {
            Text("AppAuth测试")
                .width(100.percent)
                .fontSize(24)
                .align(Alignment.Center)

            Divider()
                .strokeWidth(1)
                .color(0xcccccc)

            Button("授权流程测试")
                .width(100.percent)
                .height(50)
                .fontSize(18)
                .margin(top: 10)
                .id("AuthorizationTest")
                .onClick({evt => Router.push(url: "MainRegistration")})

            Button("用例自动化测试") // 存放在用例仓库中
                .width(100.percent)
                .height(50)
                .fontSize(18)
                .margin(top: 10)
                .id("AutoTest")
                .onClick({evt => Router.push(url: "AutoTest")})

        }
            .width(100.percent)
            .height(100.percent)
    }
}
