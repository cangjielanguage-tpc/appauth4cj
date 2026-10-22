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
import appauth.AuthorizationRequest

@Entry
@Component
class TestAuthorizationRequest01 {
    @State
    var title: String = "AuthorizationRequest 01"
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
                ("case3 001",this.case3001),
                ("case4 001",this.case4001),
                ("case5 001",this.case5001),
                ("case6 001",this.case6001),("case6 002",this.case6002),
                ("case7 001",this.case7001),("case7 002",this.case7002),
                ("case8 001",this.case8001),("case8 002",this.case8002),
                ("case9 001",this.case9001),("case9 002",this.case9002),("case9 003",case9003)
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
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setScope("ABC EFG")
        var ar=arb.build()
        var expStr=#"[ABC, EFG]"#
        commonResult(ar.getScopeSet().toArray().toString(),expStr)
        this.testDetail=this.testDetail+"getScopeSet: 获取准确即可"
    }
    func case2001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        arb.setPromptValues(promptValues)
        var ar=arb.build()
        var expStr=#"[promptValues01, promptValues02, promptValues03]"#
        commonResult(ar.getPromptValues().toArray().toString(),expStr)
        this.testDetail=this.testDetail+"getPromptValues: 获取准确即可"
    }
    func case3001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        var ar=arb.build()
        var expStr=#"[uiLocalesValues01, uiLocalesValues02, uiLocalesValues03]"#
        commonResult(ar.getUiLocales().toArray().toString(),expStr)
        this.testDetail=this.testDetail+"getUiLocales: 获取准确即可"
    }
    func case4001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setState("State 001")
        var ar=arb.build()
        var expStr=#"State 001"#
        commonResult(ar.getState(),expStr)
        this.testDetail=this.testDetail+"getState: 获取准确即可"
    }
    func case5001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        var ar=arb.build()
        var expStr=#"[eight, five, four, nine, seven, six, three, two]"#
        commonResult(ar.getClaimsLocales().toArray().toString(),expStr)
        this.testDetail=this.testDetail+"getClaimsLocales: 获取准确即可"
    }
    func case6001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var ar=arb.build()
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr03,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr04,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerialize: 参数设置为空"
    }
    func case6002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setClientId("clientId 001")
        arb.setDisplay("display 001")
        arb.setLoginHint("LoginHint 001")
        arb.setPrompt("Prompt 001")
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        arb.setPromptValues(promptValues)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        arb.setUiLocales("UiLocales")
        arb.setResponseType("ResponseType 001")
        arb.setRedirectUri(registrationEndpoint)
        arb.setScope("ABC EFG")
        arb.setState("State 001")
        arb.setNonce("Nonce 001")
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        arb.setResponseMode("ResponseMode 001")
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arb.setAdditionalParameters(map)
        var ar=arb.build()
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"two three four five six seven eight nine","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        this.testDetail=this.testDetail+"jsonSerialize: 参数全部设置"
    }
    func case7001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var ar=arb.build()
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr03,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr04,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerializeString: 参数设置为空"
    }
    func case7002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setClientId("clientId 001")
        arb.setDisplay("display 001")
        arb.setLoginHint("LoginHint 001")
        arb.setPrompt("Prompt 001")
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        arb.setPromptValues(promptValues)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        arb.setUiLocales("UiLocales")
        arb.setResponseType("ResponseType 001")
        arb.setRedirectUri(registrationEndpoint)
        arb.setScope("ABC EFG")
        arb.setState("State 001")
        arb.setNonce("Nonce 001")
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        arb.setResponseMode("ResponseMode 001")
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arb.setAdditionalParameters(map)
        var ar=arb.build()
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"two three four five six seven eight nine","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        this.testDetail=this.testDetail+"jsonSerializeString: 参数全部设置"
    }
    func case8001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var ar=arb.build()
        var arNew=AuthorizationRequest.jsonDeserialize(ar.jsonSerialize())
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr03,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr04,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonDeserialize-jsonobject: 参数设置为空"
    }
    func case8002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setClientId("clientId 001")
        arb.setDisplay("display 001")
        arb.setLoginHint("LoginHint 001")
        arb.setPrompt("Prompt 001")
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        arb.setPromptValues(promptValues)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        arb.setUiLocales("UiLocales")
        arb.setResponseType("ResponseType 001")
        arb.setRedirectUri(registrationEndpoint)
        arb.setScope("ABC EFG")
        arb.setState("State 001")
        arb.setNonce("Nonce 001")
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        arb.setResponseMode("ResponseMode 001")
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arb.setAdditionalParameters(map)
        var ar=arb.build()
        var arNew=AuthorizationRequest.jsonDeserialize(ar.jsonSerialize())
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"two three four five six seven eight nine","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResultContains(arNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr02,true)
        this.testDetail=this.testDetail+"jsonDeserialize-jsonobject: 参数全部设置"
    }
    func case9001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var ar=arb.build()
        var arNew=AuthorizationRequest.jsonDeserialize(ar.jsonSerializeString())
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}}"#
        commonResultContains(arNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerialize-String: 参数设置为空"
    }
    func case9002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setClientId("clientId 001")
        arb.setDisplay("display 001")
        arb.setLoginHint("LoginHint 001")
        arb.setPrompt("Prompt 001")
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        arb.setPromptValues(promptValues)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        arb.setUiLocales("UiLocales")
        arb.setResponseType("ResponseType 001")
        arb.setRedirectUri(registrationEndpoint)
        arb.setScope("ABC EFG")
        arb.setState("State 001")
        arb.setNonce("Nonce 001")
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        arb.setResponseMode("ResponseMode 001")
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arb.setAdditionalParameters(map)
        var ar=arb.build()
        var arNew=AuthorizationRequest.jsonDeserialize(ar.jsonSerializeString())
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"two three four five six seven eight nine","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResultContains(arNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr02,true)
        this.testDetail=this.testDetail+"jsonSerialize-String: 参数全部设置"
    }

    func case9003(): Unit{
        var params = [
            ".-*_+",
            "!\"",
            "%21%222",
            "中e12"
            ]
        for (p in params) {
        	exceptionStringTest(p, false)
        }

        try {
            AuthorizationRequest.jsonDeserialize("")
            commonResult(false)
        } catch (e: NoneValueException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResult(true)
        }
    }

    func exceptionStringTest(s: String, isRight: Bool): Unit{
        try {
            AuthorizationRequest.jsonDeserialize(s)
            commonResult(isRight)
        } catch (e: JsonException) {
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
    func commonResult<T>(actString:T,expString:T): Unit where T <: ToString & Equatable<T>{
        this.result="测试结果：${actString==expString}"
        if(actString!=expString){
            this.actDetail="真实值：${actString}"
            Hilog.error(123,"this.actString","=========this.actString=${actString}===========")
            Hilog.error(123,"this.expString","=========this.expString=${expString}===========")
        }
    }
    func commonResultContains(actString:String,expString:String,expFlag:Bool): Unit{
        this.result="测试结果：${actString.contains(expString)==expFlag}"
        Hilog.error(123,"this.actString","=========this.actString=${actString}===========")
        if(actString.contains(expString)!=expFlag && expFlag==false){
            this.actDetail="真实值：${actString}"
            Hilog.error(123,"this.actString","=========this.actString=${actString}===========")
            Hilog.error(123,"this.expString","=========this.expString=${expString}===========")
        }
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
