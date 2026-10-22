package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.router.*
import stdx.encoding.json.*
import appauth.AuthorizationServiceConfiguration
import appauth.EndSessionRequest_Builder
import std.collection.HashMap

@Entry
@Component
class TestEndSessionRequestBuilder01 {
    @State  var title: String = "EndSessionRequest_Builder 01"
    @State  var result: String = "测试结果: "
    @State  var caseName: String = "Init"
    @State  var testDetail: String = "测试内容： "
    @State  var failMsg: String = "实际异常: "
    @State  var failMsgExp: String = "预期异常信息: "
    @State  var failExpDetail: String = ""
    @State  var actDetail: String ="真实结果："
    @State  var configuration:AuthorizationServiceConfiguration=getAuthorizationServiceConfiguration()
    @State  var cases:Array<(String,()->Unit)>=[]

    protected func aboutToAppear() {
        this.cases=[
                ("case1 001",this.case1001),
                ("case2 001",this.case2001),
                ("case3 001",this.case3001),("case3 002",this.case3002),
                ("case4 001",this.case4001),
                ("case5 001",this.case5001),("case5 002",this.case5002),
                ("case6 001",this.case6001),("case6 002",this.case6002),
                ("case7 001",this.case7001),("case7 002",this.case7002),("case7 003",this.case7003),
                ("case8 001",this.case8001),("case8 002",this.case8002),("case8 003",this.case8003),
                ("case8 004",this.case8004),("case8 005",this.case8005),("case8 006",this.case8006),
                ("case8 007",this.case8007),("case8 008",this.case8008)
//                ("case8 008",this.case8008),("case8 009",this.case8009),
//                ("case8 010",this.case8010),("case8 011",this.case8011),("case8 012",this.case8012)
            ]
    }

    func build() {
        Column {
            Text(this.title).fontSize(22).fontWeight(FontWeight.Bold).textAlign(TextAlign.Center)
            Divider().backgroundColor(Color.BLACK).height(2)
            Text("当前页面用例个数： ${this.cases.size}").fontSize(20)
            Scroll(){
                Flex(FlexParams(direction: FlexDirection.Column,alignItems: ItemAlign.Center,justifyContent: FlexAlign.Center)) {
                        Column(){
                           ForEach(this.cases,itemGeneratorFunc: {
                                item: (String,()->Unit),idx:Int64 =>
                                     Button(item[0]).width(100.percent).height(25).fontSize(10).margin(top: 5).onClick({evt =>
                                        this.initParam()
                                        this.caseName=this.caseName+item[0]
                                        item[1]()
                                        Router.push(url: "TestResult",params:this.getParams())
                                    })
                           })
                           Text("已经到底部啦").fontSize(20).fontColor(Color.GRAY).height(50)
                       }
                }
            }.padding(10).margin(bottom: 10)
        }.width(100.percent).alignItems(HorizontalAlign.Start).margin(1)
    }
    func case1001():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        commonResult(true)
        esrb.build()
        this.testDetail=this.testDetail+"初始化"
    }
    func case2001():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        //esrb.setAuthorizationServiceConfiguration(this.configuration)
        commonResult(true)
        esrb.build()
        this.testDetail=this.testDetail+"setAuthorizationServiceConfiguration: 设置成功即可"
    }
    func case3001():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        try{
            esrb.setIdTokenHint("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: idTokenHint cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setIdTokenHint: 入参为空"
    }
    func case3002():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        esrb.setIdTokenHint("IdTokenHint")
        commonResult(true)
//        try{
//            esrb.setIdTokenHint("IdTokenHint")
//            commonResult(false)
//        }catch(e:NoneValueException){
//            this.failExpDetail="NoneValueException: idTokenHint cannot be empty"
//            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
//        }
        this.testDetail=this.testDetail+"setIdTokenHint: 入参非空"
    }
    func case4001():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        esrb.setPostLogoutRedirectUri(postLogoutRedirectUri)
        commonResult(true)
        esrb.build()
        this.testDetail=this.testDetail+"setPostLogoutRedirectUri: 设置成功即可"
    }
    func case5001():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        try{
            esrb.setState("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: state cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setState: 入参为空"
    }
    func case5002():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        esrb.setState("State")
        commonResult(true)
        esrb.build()
        this.testDetail=this.testDetail+"setState: 入参非空"
    }
    func case6001():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        try{
            esrb.setUiLocales("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: uiLocales cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setUiLocales: 入参为空"
    }
    func case6002():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        esrb.setUiLocales("UiLocales")
        commonResult(true)
        esrb.build()
        this.testDetail=this.testDetail+"setUiLocales: 入参非空"
    }
    func case7001():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var uiLocalesValues:Array<String>=[]
        try{
            esrb.setUiLocalesValues(uiLocalesValues)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: uiLocales cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setUiLocalesValues: 空数组"
    }
    func case7002():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var uiLocalesValues:Array<String>=["uiLocales01","uiLocales02","uiLocales03"]
        esrb.setUiLocalesValues(uiLocalesValues)
        commonResult(true)
        esrb.build()
        this.testDetail=this.testDetail+"setUiLocalesValues: 入参非空"
    }
    func case7003():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var uiLocalesValues:Array<String>=["uiLocales01","uiLocales02",""]
        try{
            esrb.setUiLocalesValues(uiLocalesValues)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: [AsciiStringListUtil] individual data cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setUiLocalesValues: 入参非空,但数组中存在元素为空字符串"
    }
    func case8001():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        esrb.setAdditionalParameters(map).build()
        commonResult(true)
        esrb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key不在原始参数"
    }
    func case8002():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var map:HashMap<String, String>=HashMap<String, String>()
        esrb.setAdditionalParameters(map).build()
        commonResult(true)
        esrb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参为空"
    }
    func case8003():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var map:HashMap<String, String>=HashMap<String, String>([("id_token_hint","value02")])
        try{
            esrb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter id_token_hint is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数id_token_hint"
    }
    func case8004():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var map:HashMap<String, String>=HashMap<String, String>([("post_logout_redirect_uri","value02")])
        try{
            esrb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter post_logout_redirect_uri is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数post_logout_redirect_uri"
    }
    func case8005():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var map:HashMap<String, String>=HashMap<String, String>([("state","value02")])
        try{
            esrb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter state is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数state"
    }
    func case8006():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var map:HashMap<String, String>=HashMap<String, String>([("ui_locales","value02")])
        try{
            esrb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter ui_locales is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数ui_locales"
    }
//    func case8007():Unit{
//        var esrb=EndSessionRequest_Builder(this.configuration)
//        var map:HashMap<String, String>=HashMap<String, String>([("code_verifier","value02")])
//        try{
//            esrb.setAdditionalParameters(map).build()
//            commonResult(false)
//        }catch(e:IllegalArgumentException){
//            this.failExpDetail="IllegalArgumentException: Parameter code_verifier is directly supported via the authorization request builder, use the builder method instead"
//            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
//        }
//        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code_verifier"
//    }
//    func case8008():Unit{
//        var esrb=EndSessionRequest_Builder(this.configuration)
//        var map:HashMap<String, String>=HashMap<String, String>([("grant_type","value02")])
//        try{
//            esrb.setAdditionalParameters(map).build()
//            commonResult(false)
//        }catch(e:IllegalArgumentException){
//            this.failExpDetail="IllegalArgumentException: Parameter grant_type is directly supported via the authorization request builder, use the builder method instead"
//            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
//        }
//        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数grant_type"
//    }
//    func case8009():Unit{
//        var esrb=EndSessionRequest_Builder(this.configuration)
//        var map:HashMap<String, String>=HashMap<String, String>([("redirect_uri","value02")])
//        try{
//            esrb.setAdditionalParameters(map).build()
//            commonResult(false)
//        }catch(e:IllegalArgumentException){
//            this.failExpDetail="IllegalArgumentException: Parameter redirect_uri is directly supported via the authorization request builder, use the builder method instead"
//            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
//        }
//        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数redirect_uri"
//    }
//    func case8010():Unit{
//        var esrb=EndSessionRequest_Builder(this.configuration)
//        var map:HashMap<String, String>=HashMap<String, String>([("refresh_token","value02")])
//        try{
//            esrb.setAdditionalParameters(map).build()
//            commonResult(false)
//        }catch(e:IllegalArgumentException){
//            this.failExpDetail="IllegalArgumentException: Parameter refresh_token is directly supported via the authorization request builder, use the builder method instead"
//            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
//        }
//        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数refresh_token"
//    }
//    func case8011():Unit{
//        var esrb=EndSessionRequest_Builder(this.configuration)
//        var map:HashMap<String, String>=HashMap<String, String>([("scope","value02")])
//        try{
//            esrb.setAdditionalParameters(map).build()
//            commonResult(false)
//        }catch(e:IllegalArgumentException){
//            this.failExpDetail="IllegalArgumentException: Parameter scope is directly supported via the authorization request builder, use the builder method instead"
//            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
//        }
//        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数scope"
//    }
//    func case8012():Unit{
//        var esrb=EndSessionRequest_Builder(this.configuration)
//        var map:HashMap<String, String>=HashMap<String, String>([("scope01",""),("","value02"),("","")])
//        esrb.setAdditionalParameters(map).build()
//        commonResult(true)
//        esrb.build()
//        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key或者value中存在空字符串"
//    }
    func case8007():Unit{
        var esrb=EndSessionRequest_Builder(this.configuration)
        var map:HashMap<String, String>=HashMap<String, String>([("scope01",""),("","value02"),("","")])
        esrb.setAdditionalParameters(map).build()
        commonResult(true)
        esrb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key或者value中存在空字符串"
    }

    func case8008():Unit{
        var params = [
            ".-*_+",
            "!\"",
            "%21%222",
            "中e12"
            ]
        for (p in params) {
            var arb=EndSessionRequest_Builder(this.configuration)
            arb.setIdTokenHint(p)
            arb.setState(p)
            arb.setUiLocales(p)
        }
        commonResult(true)
    }

    func commonResult(flag:Bool,e!:Option<Exception>=Option<Exception>.None){
        if(let Some(v)<-e){
            if(!flag){
                this.failMsg=this.failMsg+e.toString()
                this.failMsgExp=this.failMsgExp+"${this.failExpDetail}"
            }else{
                this.failMsg=""
                this.failMsgExp=""
            }
        }else{
            if(!flag){
                this.failMsg=this.failMsg+"预期有异常，但是异常未抛出"
            }else{
                this.failMsg=""
                this.failMsgExp=""
            }
        }
        this.result="测试结果：${flag}"
    }
    func initParam(){
        this.caseName = "当前用例："
        this.failMsg="异常信息："
        this.failMsgExp="预期异常信息："
        this.result="测试结果："
        this.testDetail = "测试内容："
        this.actDetail ="真实结果："
    }
    func getParams():String{
        var params=JsonObject()
        params.put("title", JsonString(this.title))
        params.put("caseName", JsonString(this.caseName))
        params.put("testDetail", JsonString(this.testDetail))
        params.put("result", JsonString(this.result))
        params.put("actDetail", JsonString(this.actDetail))
        params.put("failMsg", JsonString(this.failMsg))
        params.put("failMsgExp", JsonString(this.failMsgExp))
        return params.toString()
    }
}
