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
import appauth.AuthorizationResponse_Builder
import appauth.AuthorizationResponse

@Entry
@Component
class TestAuthorizationResponse01 {
    @State
    var title: String = "AuthorizationResponse_01"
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
                ("case4 001",this.case4001),("case4 002",this.case4002),
                ("case5 001",this.case5001),("case5 002",this.case5002),
                ("case6 001",this.case6001),
                ("case7 001",this.case7001),("case7 002",this.case7002),
                ("case8 001",this.case8001),("case8 002",this.case8002),
                ("case9 001",this.case9001),("case9 002",this.case9002),
                ("case10 001",this.case10001),("case10 002",this.case10002),("case10 003", case10003)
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
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"AuthorizationResponse初始化: 成功即可"
    }
    func case2001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        commonResult(arresp.hasAccessTokenExpired(),false)
        this.testDetail=this.testDetail+"hasAccessTokenExpired: 设置成功即可"
    }
    func case3001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        var expStr=#"[]"#
        commonResult(arresp.getScopeSet().toArray().toString(),expStr)
        this.testDetail=this.testDetail+"getScopeSet: 获取准确即可"
    }
    func case4001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        try{
            arresp.createTokenExchangeRequest()
            commonResult(false)
        }catch(e:IllegalStateException){
            this.failExpDetail="IllegalStateException: authorizationCode not available for exchange request"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"createTokenExchangeRequest: 无AuthorizationCode"
    }
    func case4002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        var arresp=arrespb.build()
        arresp.createTokenExchangeRequest()
        commonResult(true)
        this.testDetail=this.testDetail+"createTokenExchangeRequest: 有AuthorizationCode"
    }
    func case5001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        var additionalExchangeParameters=HashMap<String,String>([("key01","value01"),("key02","value02")])
        try{
            arresp.createTokenExchangeRequest(additionalExchangeParameters)
            commonResult(false)
        }catch(e:IllegalStateException){
            this.failExpDetail="IllegalStateException: authorizationCode not available for exchange request"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"createTokenExchangeRequest: authorizationCode不存在"
    }
    func case5002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        var arresp=arrespb.build()
        var additionalExchangeParameters=HashMap<String,String>()
        arresp.createTokenExchangeRequest(additionalExchangeParameters)
        commonResult(true)
        this.testDetail=this.testDetail+"createTokenExchangeRequest: authorizationCode存在"
    }

    func case6001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        var expStr=#""#
        commonResult(arresp.getState(),expStr)
        this.testDetail=this.testDetail+"getState: 获取准确即可"
    }
    func case7001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"expires_at":-1,"additional_parameters":{}}"#

        commonResultContains(arresp.jsonSerializeString(),expStr01,true)
        commonResultContains(arresp.jsonSerializeString(),expStr02,true)
        commonResultContains(arresp.jsonSerializeString(),expStr03,true)
        commonResultContains(arresp.jsonSerializeString(),expStr04,true)
        commonResultContains(arresp.jsonSerializeString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerializeString: 不设置参数 "
    }
    func case7002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setState("State 001")
        arrespb.setTokenType("TokenType 001")
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        arrespb.setAccessToken("AccessToken 001")
        arrespb.setAccessTokenExpiresIn(10)
        arrespb.setAccessTokenExpirationTime(10)
        arrespb.setIdToken("IdToken 001")
        arrespb.setScope("Scope 001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arrespb.setAdditionalParameters(map).build()
        var arresp=arrespb.build()
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"state":"State 001","token_type":"TokenType 001","code":"AuthorizationCode 001","access_token":"AccessToken 001","expires_at":10,"id_token":"IdToken 001","scope":"Scope 001","additional_parameters":{"key01":"value01","key02":"value02"}}"#

        commonResultContains(arresp.jsonSerializeString(),expStr01,true)
        commonResultContains(arresp.jsonSerializeString(),expStr02,true)
        commonResultContains(arresp.jsonSerializeString(),expStr03,true)
        commonResultContains(arresp.jsonSerializeString(),expStr04,true)
        commonResultContains(arresp.jsonSerializeString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerializeString: 设置全部参数 "
    }
    func case8001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()

        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"expires_at":-1,"additional_parameters":{}}"#

        commonResultContains(arresp.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerialize: 不设置参数 "
    }
    func case8002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setState("State 001")
        arrespb.setTokenType("TokenType 001")
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        arrespb.setAccessToken("AccessToken 001")
        arrespb.setAccessTokenExpiresIn(10)
        arrespb.setAccessTokenExpirationTime(10)
        arrespb.setIdToken("IdToken 001")
        arrespb.setScope("Scope 001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arrespb.setAdditionalParameters(map).build()
        var arresp=arrespb.build()

        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"state":"State 001","token_type":"TokenType 001","code":"AuthorizationCode 001","access_token":"AccessToken 001","expires_at":10,"id_token":"IdToken 001","scope":"Scope 001","additional_parameters":{"key01":"value01","key02":"value02"}}"#

        commonResultContains(arresp.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerialize: 设置全部参数 "
    }
    func case9001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        var arrespNew=AuthorizationResponse.jsonDeserialize(arresp.jsonSerialize())
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"expires_at":-1,"additional_parameters":{}}"#

        commonResultContains(arrespNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonDeserialize-jsonObject: 不设置参数 "
    }
    func case9002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setState("State 001")
        arrespb.setTokenType("TokenType 001")
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        arrespb.setAccessToken("AccessToken 001")
        arrespb.setAccessTokenExpiresIn(10)
        arrespb.setAccessTokenExpirationTime(10)
        arrespb.setIdToken("IdToken 001")
        arrespb.setScope("Scope 001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arrespb.setAdditionalParameters(map).build()
        var arresp=arrespb.build()
        var arrespNew=AuthorizationResponse.jsonDeserialize(arresp.jsonSerialize())
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"state":"State 001","token_type":"TokenType 001","code":"AuthorizationCode 001","access_token":"AccessToken 001","expires_at":10,"id_token":"IdToken 001","scope":"Scope 001","additional_parameters":{"key01":"value01","key02":"value02"}}"#

        commonResultContains(arrespNew.jsonSerializeString(),expStr01,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr02,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr03,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr04,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonDeserialize-jsonObject: 设置全部参数 "
    }
    func case10001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        var arrespNew=AuthorizationResponse.jsonDeserialize(arresp.jsonSerializeString())

        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"expires_at":-1,"additional_parameters":{}}"#

        commonResultContains(arrespNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonDeserialize-string: 不设置参数 "
    }
    func case10002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setState("State 001")
        arrespb.setTokenType("TokenType 001")
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        arrespb.setAccessToken("AccessToken 001")
        arrespb.setAccessTokenExpiresIn(10)
        arrespb.setAccessTokenExpirationTime(10)
        arrespb.setIdToken("IdToken 001")
        arrespb.setScope("Scope 001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arrespb.setAdditionalParameters(map).build()
        var arresp=arrespb.build()
        var arrespNew=AuthorizationResponse.jsonDeserialize(arresp.jsonSerializeString())
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"state":"State 001","token_type":"TokenType 001","code":"AuthorizationCode 001","access_token":"AccessToken 001","expires_at":10,"id_token":"IdToken 001","scope":"Scope 001","additional_parameters":{"key01":"value01","key02":"value02"}}"#

        commonResultContains(arrespNew.jsonSerializeString(),expStr01,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr02,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr03,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr04,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr05,true)

        this.testDetail=this.testDetail+"jsonDeserialize-string: 设置全部参数 "
    }

    func case10003(): Unit{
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
            AuthorizationResponse.jsonDeserialize("")
            commonResult(false)
        } catch (e: NoneValueException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResult(true)
        }
    }

    func exceptionStringTest(s: String, isRight: Bool): Unit{
        try {
            AuthorizationResponse.jsonDeserialize(s)
            commonResult(isRight)
        } catch (e: JsonException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResult(!isRight)
        }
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
