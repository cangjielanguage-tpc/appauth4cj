/**
 * Created on 2026/10/15
 */
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.router.Router

@Entry
@Component
public class AutoTest {
    func build() {
         Column {
            Text("测试主页面")
                // 宽度
                .width(100.percent)
                // 文本颜色
                .fontColor(0x000000)
                // 背景颜色
                .backgroundColor(0xFFFFFF)
                // 字体大小
                .fontSize(20)
                //设置文字居中
                .textAlign(TextAlign.Center)
            Divider()
                // 分割线颜色
                .color(0x000000)
                // 分割线高度
                .strokeWidth(1)
                // 内边距属性
                .margin(top: 10, bottom: 10)
            Scroll() {
                Column {
                    Button("TestAuthorizationRequest01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestAuthorizationRequest01")
                        .onClick {Router.push(url: "TestAuthorizationRequest01")}

                    Button("TestAuthorizationRequestBuilder01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestAuthorizationRequestBuilder01")
                        .onClick {Router.push(url: "TestAuthorizationRequestBuilder01")}

                    Button("TestAuthorizationRequestBuilder02")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestAuthorizationRequestBuilder02")
                        .onClick {Router.push(url: "TestAuthorizationRequestBuilder02")}

                    Button("TestAuthorizationRequestBuilder03")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestAuthorizationRequestBuilder03")
                        .onClick {Router.push(url: "TestAuthorizationRequestBuilder03")}

                    Button("TestAuthorizationResponse01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestAuthorizationResponse01")
                        .onClick {Router.push(url: "TestAuthorizationResponse01")}

                    Button("TestAuthorizationResponseBuilder01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestAuthorizationResponseBuilder01")
                        .onClick {Router.push(url: "TestAuthorizationResponseBuilder01")}

                    Button("TestAuthorizationResponseBuilder02")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestAuthorizationResponseBuilder02")
                        .onClick {Router.push(url: "TestAuthorizationResponseBuilder02")}

                    Button("TestEndSessionRequest01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestEndSessionRequest01")
                        .onClick {Router.push(url: "TestEndSessionRequest01")}

                    Button("TestEndSessionRequestBuilder01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestEndSessionRequestBuilder01")
                        .onClick {Router.push(url: "TestEndSessionRequestBuilder01")}

                    Button("TestEndSessionResponse01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestEndSessionResponse01")
                        .onClick {Router.push(url: "TestEndSessionResponse01")}

                    Button("TestEndSessionResponseBuilder01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestEndSessionResponseBuilder01")
                        .onClick {Router.push(url: "TestEndSessionResponseBuilder01")}

                    Button("TestRegistrationRequest01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestRegistrationRequest01")
                        .onClick {Router.push(url: "TestRegistrationRequest01")}

                    Button("TestRegistrationRequest_Builder01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestRegistrationRequest_Builder01")
                        .onClick {Router.push(url: "TestRegistrationRequest_Builder01")}

                    Button("TestRegistrationResponse01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestRegistrationResponse01")
                        .onClick {Router.push(url: "TestRegistrationResponse01")}

                    Button("TestRegistrationResponseBuilder01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestRegistrationResponseBuilder01")
                        .onClick {Router.push(url: "TestRegistrationResponseBuilder01")}

                    Button("TestRegistrationResponseBuilder02")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestRegistrationResponseBuilder02")
                        .onClick {Router.push(url: "TestRegistrationResponseBuilder02")}

                    Button("Stander01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("Stander01")
                        .onClick {Router.push(url: "Stander01")}

                    Button("TestTokenRequest01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestTokenRequest01")
                        .onClick {Router.push(url: "TestTokenRequest01")}

                    Button("TestTokenRequestBuilder01")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestTokenRequestBuilder01")
                        .onClick {Router.push(url: "TestTokenRequestBuilder01")}

                    Button("TestTokenRequestBuilder02")
                        .height(30)
                        .width(80.percent)
                        .shape(ShapeType.Capsule)
                        .fontColor(0xFFFFFF)
                        .padding(2)
                        .align(Alignment.Center)
                        .margin(3)
                        .fontSize(12)
                        .id("TestTokenRequestBuilder02")
                        .onClick {Router.push(url: "TestTokenRequestBuilder02")}

                }
                .width(100.percent)
            }
            .scrollable(ScrollDirection.Vertical)
        }.padding(top: 10.0)
    }
}