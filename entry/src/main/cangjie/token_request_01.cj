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
import ohos.ability.Params
import ohos.hilog.Hilog

@Entry
@Component
class TestTokenRequest01 {
    @State var title: String = "TokenRequest 01"
    @State var result: String = "测试结果: "
    @State var caseName: String = "当前用例："
    @State var failMsg: String = "实际异常: "
    @State var failMsgExp: String = "预期异常信息: "
    @State var failExpDetail: String = ""
    @State var actDetail: String ="真实结果："
    @State var testDetail = "测试内容： "
    @State var esr:TokenRequest=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"dasfsdadfgasgfdasgfagfafgdfgsdfsaf").build()
    @State var cases:Array<(String,()->Unit)>=[]
    protected func aboutToAppear() {
        this.cases=[
            ("case1 001",this.case1001),("case1 002",this.case1002),("case2 001",this.case2001),
            ("case2 002",this.case2002),("case2 003",this.case2003),("case3 001",this.case3001),
            ("case3 002",this.case3002),("case4 001",this.case4001),("case4 002",this.case4002),
            ("case5 001",this.case5001),("case5 002",this.case5002),
            ("case6 001",this.case6001),("case6 002",this.case6002),("case6 003",this.case6003),("case6 004",case6004)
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
        this.testDetail=this.testDetail+"getScopeSet：设置为空获取"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        this.esr=trb.build()
        var tmpData=this.esr.getScopeSet()
        var tmpArr:ArrayList<String>=ArrayList<String>()
        for (item in tmpData){
           tmpArr.add(item)
        }
        commonResult(tmpArr.size,0)
    }
    func case1002():Unit{
        this.testDetail=this.testDetail+"getScopeSet：设置非空获取"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        var scopes=["scope01","scope02","scopE03","scOpe04"]
        trb.setScopes(scopes)
        this.esr=trb.build()
        var tmpData=this.esr.getScopeSet()
        var tmpArr:ArrayList<String>=ArrayList<String>()
        for (item in tmpData){
           tmpArr.add(item)
        }
        commonResult(tmpArr.size,scopes.size)
    }

    func case2001():Unit{
        this.testDetail=this.testDetail+"getRequestParameters：默认值获取"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        this.esr=trb.build()
        var tmpMap=this.esr.getRequestParameters()
        commonResult(tmpMap.size,5)
        for ((key,value) in tmpMap){
                this.actDetail=this.actDetail+"("+key+","+value+")\n"
        }
    }
    func case2002():Unit{
        this.testDetail=this.testDetail+"getRequestParameters： 不设置额外参数"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        trb.setGrantType("GrantType")
        trb.setRedirectUri(AuthUri.parse("https://testidp.example.com/authorize"))
        trb.setAuthorizationCode("AuthorizationCode")
        trb.setRefreshToken("RefreshToken")
        trb.setCodeVerifier("CodeVerifierCodeVerifierCodeVerifierCodeVerifier")
        trb.setScope("Scope001")
        this.esr=trb.build()
        var tmpMap=this.esr.getRequestParameters()
        for ((key,value) in tmpMap){
                this.actDetail=this.actDetail+"("+key+","+value+")\n"
        }
        commonResult(tmpMap.size,6)
    }
    func case2003():Unit{
        this.testDetail=this.testDetail+"getRequestParameters： 设置额外参数"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        trb.setGrantType("GrantType")
        trb.setRedirectUri(AuthUri.parse("https://testidp.example.com/authorize"))
        trb.setAuthorizationCode("AuthorizationCode")
        trb.setRefreshToken("RefreshToken")
        trb.setCodeVerifier("CodeVerifierCodeVerifierCodeVerifierCodeVerifier")
        trb.setScope("Scope001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        trb.setAdditionalParameters(map)
        this.esr=trb.build()
        var tmpMap=this.esr.getRequestParameters()
        for ((key,value) in tmpMap){
                this.actDetail=this.actDetail+"("+key+","+value+")\n"
        }
        commonResult(tmpMap.size,8)
    }
    func case3001():Unit{
        this.testDetail=this.testDetail+"jsonSerialize： 无其他配置"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        this.esr=trb.build()
        var tmp:String=this.esr.jsonSerialize().toString()
        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"ClientId 001","grantType":"GrantType","authorizationCode":"AuthorizationCode","refreshToken":"RefreshToken","additionalParameters":{}}"#
        commonResult(tmp,exp)
    }
    func case3002():Unit{
        this.testDetail=this.testDetail+"jsonSerialize： 有配置参数"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        trb.setGrantType("GrantType")
        trb.setRedirectUri(AuthUri.parse("https://testidp.example.com/authorize"))
        trb.setAuthorizationCode("AuthorizationCode")
        trb.setRefreshToken("RefreshToken")
        trb.setCodeVerifier("CodeVerifierCodeVerifierCodeVerifierCodeVerifier")
        trb.setScope("Scope001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        trb.setAdditionalParameters(map)
        this.esr=trb.build()
        var tmp:String=this.esr.jsonSerialize().toString()
        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"ClientId 001","grantType":"GrantType","redirectUri":"https://testidp.example.com/authorize","scope":"Scope001","authorizationCode":"AuthorizationCode","refreshToken":"RefreshToken","codeVerifier":"CodeVerifierCodeVerifierCodeVerifierCodeVerifier","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResult(tmp,exp)
    }
    func case4001():Unit{
        this.testDetail=this.testDetail+"jsonSerializeString： 无配置参数"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        this.esr=trb.build()
        var tmp=this.esr.jsonSerializeString()
        var exp=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"ClientId 001","grantType":"GrantType","authorizationCode":"AuthorizationCode","refreshToken":"RefreshToken","additionalParameters":{}}"#
        commonResult(tmp,exp)
    }
    func case4002():Unit{
        this.testDetail=this.testDetail+"jsonSerializeString： 有配置参数"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        trb.setGrantType("GrantType")
        trb.setRedirectUri(AuthUri.parse("https://testidp.example.com/authorize"))
        trb.setAuthorizationCode("AuthorizationCode")
        trb.setRefreshToken("RefreshToken")
        trb.setCodeVerifier("CodeVerifierCodeVerifierCodeVerifierCodeVerifier")
        trb.setScope("Scope001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        trb.setAdditionalParameters(map)
        this.esr=trb.build()
        var tmp:String=this.esr.jsonSerializeString()
        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"ClientId 001","grantType":"GrantType","redirectUri":"https://testidp.example.com/authorize","scope":"Scope001","authorizationCode":"AuthorizationCode","refreshToken":"RefreshToken","codeVerifier":"CodeVerifierCodeVerifierCodeVerifierCodeVerifier","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResult(tmp,exp)
    }
    func case5001():Unit{
        this.testDetail=this.testDetail+"jsonDeserialize： 合法构建"
        var trb=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"ClientId 001")
        this.esr=trb.build()
        var tmpJson=this.esr.jsonSerializeString()
        var tr=TokenRequest.jsonDeserialize(tmpJson)
        var tmp=tr.jsonSerializeString()
//        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"","nonce":"dasfsdadfgasgfdasgfagfafgdfgsdfsaf","grantType":"GrantType","scope":"AuthorizationCode","refreshToken":"RefreshToken","additionalParameters":{}}"#
        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"ClientId 001","grantType":"GrantType","authorizationCode":"AuthorizationCode","refreshToken":"RefreshToken","additionalParameters":{}}"#
        commonResult(tmp,exp)
    }
    func case5002():Unit{
        this.testDetail=this.testDetail+"jsonDeserialize： 非法构建"
        try {
        	var tr=TokenRequest.jsonDeserialize("bool")
            var tmp=tr.jsonSerializeString()
            commonResult(false)
        } catch (e: JsonException) {
            commonResult(true)
        }
//        var tr=TokenRequest.jsonDeserialize("bool")
//        var tmp=tr.jsonSerializeString()
//        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"ClientId 001","nonce":"dasfsdadfgasgfdasgfagfafgdfgsdfsaf","grantType":"GrantType","scope":"AuthorizationCode","refreshToken":"RefreshToken","additionalParameters":{}}"#
//        commonResult(tmp,exp)
    }
    func case6001():Unit{
        this.testDetail=this.testDetail+"jsonDeserialize： 合法构建"
        var tmpJson=this.esr.jsonSerialize()
        var tr=TokenRequest.jsonDeserialize(tmpJson)
        var tmp=tr.jsonSerializeString()
//        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"","nonce":"dasfsdadfgasgfdasgfagfafgdfgsdfsaf","grantType":"GrantType","scope":"AuthorizationCode","refreshToken":"RefreshToken","additionalParameters":{}}"#
        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"ClientId 001","grantType":"GrantType","authorizationCode":"AuthorizationCode","refreshToken":"RefreshToken","additionalParameters":{}}"#
        commonResult(tmp,exp)
    }
    func case6002():Unit{
        this.testDetail=this.testDetail+"jsonDeserialize： 非法构建空JsonObject"
        try {
        	var tr=TokenRequest.jsonDeserialize(JsonObject())
            var tmp=tr.jsonSerializeString()
            commonResult(false)
        } catch (e: NoneValueException) {
            commonResult(true)
        }

//        var tr=TokenRequest.jsonDeserialize(JsonObject())
//        var tmp=tr.jsonSerializeString()
//        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"","nonce":"dasfsdadfgasgfdasgfagfafgdfgsdfsaf","grantType":"GrantType","scope":"AuthorizationCode","refreshToken":"RefreshToken","additionalParameters":{}}"#
//        commonResult(tmp,exp)
    }
    func case6003():Unit{
        this.testDetail=this.testDetail+"jsonDeserialize： 非法构建非空"
        try {
        	var tr=TokenRequest.jsonDeserialize(JsonObject(HashMap<String, JsonValue>([("KEY01",JsonInt(11)),("KEY02",JsonBool(true))])))
            var tmp=tr.jsonSerializeString()
            commonResult(false)
        } catch (e: NoneValueException) {
            commonResult(true)
        }
//        var tr=TokenRequest.jsonDeserialize(JsonObject(HashMap<String, JsonValue>([("KEY01",JsonInt(11)),("KEY02",JsonBool(true))])))
//        var tmp=tr.jsonSerializeString()
//        var exp:String=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"","nonce":"dasfsdadfgasgfdasgfagfafgdfgsdfsaf","grantType":"GrantType","scope":"AuthorizationCode","refreshToken":"RefreshToken","additionalParameters":{}}"#
//        commonResult(tmp,exp)
    }

    func case6004(): Unit{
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
            TokenRequest.jsonDeserialize("")
            commonResult(false)
        } catch (e: NoneValueException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResult(true)
        }
    }

    func exceptionStringTest(s: String, isRight: Bool): Unit{
        try {
            TokenRequest.jsonDeserialize(s)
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
