/**
 * Created on 2025/12/6
 */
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
import appauth.EndSessionRequest
import ohos.hilog.Hilog
import appauth.AuthorizationRequest_Builder

@Entry
@Component
class TestAuthorizationRequestBuilder03 {
    @State
    var title: String = "AuthorizationRequestBuilder 03"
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
                ("case20 001",this.case20001),("case20 002",this.case20002),("case20 003",this.case20003),
                ("case21 001",this.case21001),("case21 002",this.case21002),("case21 003",this.case21003),("case21 004",this.case21004),("case21 005",this.case21005),
                ("case21 006",this.case21006),("case21 007",this.case21007),("case21 008",this.case21008),("case21 009",this.case21009),("case21 010",this.case21010),
                ("case21 011",this.case21011),("case21 012",this.case21012),("case21 013",this.case21013),("case21 014",this.case21014),("case21 015",this.case21015),
                ("case21 016",this.case21016),("case21 017",this.case21017),("case21 018",this.case21018),("case21 019",this.case21019)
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
    func case20001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var claimsLocalesValues:Array<String>=[]
        arb.setClaimsLocales(claimsLocalesValues)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setClaimsLocales: 入参数组为空"
    }
    func case20002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setClaimsLocales: 入参数组非空"
    }
    func case20003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var claimsLocalesValues:Array<String>=["","three","four","five","six","seven","eight","nine"]
        try{
            arb.setClaimsLocales(claimsLocalesValues)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: [AsciiStringListUtil] individual data cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setClaimsLocales: 入参数组非空，但元素存在空"
    }
    func case21001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arb.setAdditionalParameters(map).build()
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key不在原始参数"
    }
    func case21002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>()
        arb.setAdditionalParameters(map).build()
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参为空"
    }
    func case21003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("client_id","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter client_id is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数client_id"
    }
    func case21004():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("code_challenge","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter code_challenge is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code_challenge"
    }
    func case21005():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("code_challenge_method","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter code_challenge_method is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code_challenge_method"
    }
    func case21006():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("display","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter display is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数display"
    }
    func case21007():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("login_hint","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter login_hint is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数login_hint"
    }
    func case21008():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("prompt","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter prompt is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数prompt"
    }
    func case21009():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("ui_locales","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter ui_locales is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数ui_locales"
    }
    func case21010():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("redirect_uri","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter redirect_uri is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数redirect_uri"
    }
    func case21011():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("response_mode","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter response_mode is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数response_mode"
    }
    func case21012():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("response_type","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter response_type is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数response_type"
    }
    func case21013():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("scope","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter scope is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数scope"
    }
    func case21014():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("state","value02")])
        arb.setAdditionalParameters(map).build()
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数state"
    }
    func case21015():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("nonce","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter nonce is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数nonce"
    }
    func case21016():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("claims","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter claims is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数claims"
    }
    func case21017():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("claims_locales","value02")])
        try{
            arb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter claims_locales is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数claims_locales"
    }
    func case21018():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var map:HashMap<String, String>=HashMap<String, String>([("","value02"),("scope01",""),("","")])
        arb.setAdditionalParameters(map).build()
        commonResult(true)
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key,value中存在空字符串"
    }

    func case21019():Unit{
        var params = [
            ".-*_+",
            "!\"",
            "%21%222",
            "中e12"
            ]
        for (p in params) {
            var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
            arb.setClientId(p)
            arb.setDisplay(p)
            arb.setLoginHint(p)
            arb.setPrompt(p)
            arb.setUiLocales(p)
            arb.setResponseType(p)
            arb.setScope(p)
            arb.setState(p)
            arb.setNonce(p)
            arb.setResponseMode(p)

            exceptionStringTest(arb, p, false)
        }
    }

    func exceptionStringTest(arb: AuthorizationRequest_Builder, p: String, isRight: Bool): Unit{
        try {
            arb.setCodeVerifier(p)
            arb.setCodeVerifier(p, p, p)
            commonResult(isRight)
        } catch (e: IllegalArgumentException | NoneValueException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResult(!isRight)
        }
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