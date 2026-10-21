package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import stdx.encoding.json.*
import std.collection.*
import appauth.TokenRequest_Builder
import appauth.TokenRequest
import appauth.AuthUri
import ohos.router.Router
import ohos.hilog.Hilog

@Entry
@Component
class TestResult {
    @State var title: String = "Test Result"
    @State var testClass: String = "Init"
    @State var result: String = "测试结果: "
    @State var caseName: String = "当前用例："
    @State var failMsg: String = "实际异常: "
    @State var failMsgExp: String = "预期异常信息: "
    @State var failExpDetail: String = ""
    @State var actDetail: String ="真实结果："
    @State var testDetail = "测试内容： "
    protected func aboutToAppear() {
        var tmp=JsonValue.fromStr(Router.getParams().getOrThrow()) as JsonObject
        if(let Some(v)<-tmp){
            Hilog.error(123,"传参","=====================${v.toString()}======================")
            this.testClass=v.get("title").getOrThrow().asString().getValue()
            this.caseName=v.get("caseName").getOrThrow().asString().getValue()
            this.testDetail=v.get("testDetail").getOrThrow().asString().getValue()
            this.result=v.get("result").getOrThrow().asString().getValue()
            this.failMsg=v.get("failMsg").getOrThrow().asString().getValue()
            this.failMsgExp=v.get("failMsgExp").getOrThrow().asString().getValue()
            this.actDetail=v.get("actDetail").getOrThrow().asString().getValue()
        }
    }
    func build() {
        Column(){
            Text(this.title).fontSize(22).fontWeight(FontWeight.Bold).textAlign(TextAlign.Center)
            Divider().backgroundColor(Color.BLACK).height(2)
            Text(this.testClass).fontSize(25).fontColor(Color.RED).textAlign(TextAlign.Center).margin(1)
            Column(){
                Text(this.caseName).fontSize(25).fontColor(Color.RED).textAlign(TextAlign.Start).margin(1)
                Text(this.testDetail).fontSize(20).fontColor(Color.RED).textAlign(TextAlign.Start).margin(1)
                Text(this.result).fontSize(20).fontColor(Color.RED).textAlign(TextAlign.Start).margin(1).id("result")
                Text(this.failMsg).fontSize(20).fontColor(Color.RED).textAlign(TextAlign.Start).margin(1)
                Text(this.failMsgExp).fontSize(20).fontColor(Color.RED).textAlign(TextAlign.Start).margin(1)
                Text(this.actDetail).fontSize(20).fontColor(Color.RED).textAlign(TextAlign.Start).margin(1)
            }.alignItems(HorizontalAlign.Start).margin(1).width(100.percent)
        }

    }

}
