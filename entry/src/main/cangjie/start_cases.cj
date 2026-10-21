package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.prompt_action.PromptAction
import ohos.router.Router
import std.math.floor
import std.convert.Parsable

@Entry
@Component
class InitTest {
    var cases:Array<Array<String>>=getRunCases()
    let scroller = Scroller()

    func build() {
         Column {
            Text("测试入口")
                // 宽度
                .width(100.percent)
                // 文本颜色
                .fontColor(0x000000)
                // 背景颜色
                .backgroundColor(0xFFFFFF)
                // 字体大小
                .fontSize(25)
                //设置文字居中
                .textAlign(TextAlign.Center)
            Divider()
                // 分割线颜色
                .color(0x000000)
                // 分割线高度
                .strokeWidth(1)
                // 内边距属性
                .margin(top: 10, bottom: 10)
            ForEach(
                this.cases,
                itemGeneratorFunc: {
                    item: Array<String>, idx: Int64 =>
                        Button("${item[1]}").height(40).width(80.percent).shape(ShapeType.Capsule).fontColor(0xFFFFFF).padding(5).align(Alignment.Center).margin(5).fontSize(13).onClick {Router.push(url: item[0])}
                    }
            )

        }.padding(top: 50.0)
    }
}


