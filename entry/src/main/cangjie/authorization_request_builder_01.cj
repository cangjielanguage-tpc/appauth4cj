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
class TestAuthorizationRequestBuilder01 {
    @State
    var title: String = "AuthorizationRequestBuilder 01"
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
                ("case1 001",this.case1001),("case1 002",this.case1002),("case1 003",this.case1003),
                ("case2 001",this.case2001),
                ("case3 001",this.case3001),("case3 002",this.case3002),
                ("case4 001",this.case4001),("case4 002",this.case4002),
                ("case5 001",this.case5001),("case5 002",this.case5002),
                ("case6 001",this.case6001),("case6 002",this.case6002),
                ("case7 001",this.case7001),("case7 002",this.case7002),
                ("case8 001",this.case8001),("case8 002",this.case8002),("case8 003",this.case8003),
                ("case9 001",this.case9001),("case9 002",this.case9002),
                ("case10 001",this.case10001),("case10 002",this.case10002),
                ("case11 001",this.case11001)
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
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"AuthorizationRequest_Builder初始化: 参数均不为空"
    }
    func case1002():Unit{
        try{
            var arb=AuthorizationRequest_Builder(this.configuration,"","responseType",authorizationEndpoint)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: client ID cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"AuthorizationRequest_Builder初始化: clientId为空"
    }
    func case1003():Unit{
        try{
            var arb=AuthorizationRequest_Builder(this.configuration,"clientId","",authorizationEndpoint)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: expected response type cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"AuthorizationRequest_Builder初始化: responseType为空"
    }
    func case2001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setAuthorizationServiceConfiguration(this.configuration)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setAuthorizationServiceConfiguration: 设置成功即可"
    }
    func case3001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setClientId("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: client ID cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setClientId: 入参为空"
    }
    func case3002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setClientId("clientId 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setClientId: 入参非空"
    }
    func case4001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setDisplay("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: display cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setDisplay: 入参为空"
    }
    func case4002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setDisplay("display 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setDisplay: 入参非空"
    }
    func case5001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setLoginHint("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: loginHint cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setLoginHint: 入参为空"
    }
    func case5002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setLoginHint("LoginHint 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setLoginHint: 入参非空"
    }
    func case6001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setPrompt("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: prompt cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setPrompt: 入参为空"
    }
    func case6002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setPrompt("Prompt 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setPrompt: 入参非空"
    }
    func case7001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var promptValues:Array<String>=[]
        arb.setPromptValues(promptValues)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setPromptValues: 空数组"
    }
    func case7002():Unit{
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setPromptValues(promptValues)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setPromptValues: 入参非空"
    }
    func case8001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var uiLocalesValues:Array<String>=[]
        arb.setUiLocalesValues(uiLocalesValues)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setUiLocalesValues: 空数组"
    }
    func case8002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setUiLocalesValues: 入参非空"
    }
    func case8003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02",""]
        try{
            arb.setUiLocalesValues(uiLocalesValues)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: [AsciiStringListUtil] individual data cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setUiLocalesValues: 入参非空,但数组中存在元素为空字符串"
    }
    func case9001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setUiLocales("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: uiLocales cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setUiLocales: 入参为空"
    }
    func case9002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setUiLocales("UiLocales")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setUiLocales: 入参非空"
    }
    func case10001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setResponseType("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: expected response type cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setResponseType: 入参为空"
    }
    func case10002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setResponseType("ResponseType 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setResponseType: 入参非空"
    }
    func case11001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setRedirectUri(registrationEndpoint)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setRedirectUri: 设置成功即可"
    }
    func case12001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setScope("")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setScope 为空"
    }
    func case12002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setScope("ABC EFG")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setScope 为非法"
    }
    func case12003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setScope("ABC + EFG+ wxh")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setScope 为合法"
    }
    func case13001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var scopes:Array<String>=["a","b","c","d e"]
        arb.setScopes(scopes)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setScopes 为非空数组"
    }
    func case13002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var scopes:Array<String>=[]
        arb.setScopes(scopes)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setScopes 为空数组"
    }
    func case14001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setState("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: state cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setState: 入参为空"
    }
    func case14002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setState("State 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setState: 入参非空"
    }
    func case15001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setNonce("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: nonce cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setNonce: 入参为空"
    }
    func case15002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setNonce("Nonce 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setNonce: 入参非空"
    }
    func case16001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier=""
        try{
            arb.setCodeVerifier(codeVerifier)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier length is shorter than allowed by the PKCE specification"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: 入参为空,异常,当前长度${codeVerifier.size}"
    }
    func case16002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setCodeVerifier: CodeVerifier长度大于等于43,当前长度${codeVerifier.size}"
    }
    func case16003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+
        "0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"01234567"//128
        arb.setCodeVerifier(codeVerifier)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setCodeVerifier: CodeVerifier长度大于等于128,当前长度${codeVerifier.size}"
    }
    func case16004():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+
        "0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"012345678"//130
        try{
            arb.setCodeVerifier(codeVerifier)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier length is longer than allowed by the PKCE specification"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: CodeVerifier长度大于等于128,当前长度${codeVerifier.size}"
    }
    func case16005():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="abcdefghijklmnopqrstuv+++%$#wxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        try{
            arb.setCodeVerifier(codeVerifier)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier string contains illegal characters"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: 包含不合法的字符，合法正则：\"^[0-9a-zA-Z\\-\\.\\_\\~]{43,128}$\",当前长度${codeVerifier.size}"
    }
    func case16006():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQ0123456789"
        arb.setCodeVerifier(codeVerifier)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setCodeVerifier: 合法格式,当前长度${codeVerifier.size}"
    }
    func case17001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier:String="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        var codeVerifierChallenge:String=""
        var codeVerifierChallengeMethod:String=""
        try{
            arb.setCodeVerifier(codeVerifier,codeVerifierChallenge,codeVerifierChallengeMethod)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: code verifier challenge cannot be empty if verifier is set"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: verifier被设置,但code verifier challenge 为空"
    }
    func case17002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier:String="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        var codeVerifierChallenge:String="adv"
        var codeVerifierChallengeMethod:String=""
        try{
            arb.setCodeVerifier(codeVerifier,codeVerifierChallenge,codeVerifierChallengeMethod)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: code verifier challenge method cannot be empty if verifier is set"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: verifier被设置,但 code verifier challenge method 为空"
    }
    func case17003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier:String=""
        var codeVerifierChallenge:String="adv"
        var codeVerifierChallengeMethod:String=""
        try{
            arb.setCodeVerifier(codeVerifier,codeVerifierChallenge,codeVerifierChallengeMethod)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: code verifier challenge must be null if verifier is null"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: codeVerifier为空,codeverifierchallenge"
    }
    func case17004():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier:String=""
        var codeVerifierChallenge:String=""
        var codeVerifierChallengeMethod:String="codeVerifierChallengeMethod"
        try{
            arb.setCodeVerifier(codeVerifier,codeVerifierChallenge,codeVerifierChallengeMethod)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: code verifier challenge method must be null if verifier is null"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: codeVerifier为空,code verifier challenge method不为空"
    }

    func case18001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setResponseMode("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: responseMode cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setResponseMode: 入参为空"
    }
    func case18002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setResponseMode("ResponseMode 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setResponseMode: 入参非空"
    }

    func case19001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setClaims: 入参非空jsonObject"
    }
    func case19002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var claims:JsonObject=JsonObject()
        arb.setClaims(claims)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setClaims: 入参空jsonObject"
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
