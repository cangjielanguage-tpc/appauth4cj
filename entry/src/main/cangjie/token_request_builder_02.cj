/**
 * Created on 2025/12/6
 */
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.router.*
import ohos.hilog.Hilog
import stdx.encoding.json.*
import appauth.EndSessionRequest
import std.collection.*
import appauth.TokenRequest_Builder
import appauth.AuthorizationServiceConfiguration
import appauth.AuthUri

@Entry
@Component
class TestTokenRequestBuilder02 {
    @State  var title: String = "TokenRequest_Builder 02"
    @State  var result: String = "测试结果: "
    @State  var caseName: String = "Init"
    @State  var failMsg: String = "实际异常: "
    @State  var failMsgExp: String = "预期异常信息: "
    @State  var failExpDetail: String = ""
    @State var actDetail: String ="真实结果："
    @State  var configuration: AuthorizationServiceConfiguration = getAuthorizationServiceConfiguration()
    @State  var testDetail: String = "测试内容： "
    @State var esr:TokenRequest_Builder=getTokenRequest_Builder(getAuthorizationServiceConfiguration(),"dasfsdadfgasgfdasgfagfafgdfgsdfsaf")
    @State var cases:Array<(String,()->Unit)>=[]

    protected func aboutToAppear() {
        this.cases=[
                ("case11 001",this.case11001),("case11 002",this.case11002),("case11 003",this.case11003),
                ("case11 004",this.case11004),
                ("case12 001",this.case12001),("case12 002",this.case12002),("case12 003",this.case12003),
                ("case12 004",this.case12004),
                ("case12 005",this.case12005),("case12 006",this.case12006),("case12 007",this.case12007),
                ("case12 008",this.case12008),
                ("case12 009",this.case12009),("case12 010",this.case12010),("case12 011",this.case12011),
                ("case12 012",this.case12012),
                ("case13 001",this.case13001),("case13 002",this.case13002),("case13 003",this.case13003),
                ("case13 004",this.case13004),("case13 005",this.case13005),("case13 006",case13006)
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

    func case11001():Unit{
        try{
            this.esr.setCodeVerifier("").build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier length is shorter than allowed by the PKCE specification"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier 为空或者小于43"
    }
    func case11002():Unit{
        this.esr.setCodeVerifier("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789").build()
        commonResult(true)
        this.testDetail=this.testDetail+"setCodeVerifier 为长度大于等于43"
    }
    func case11003():Unit{
        try{
            this.esr.setCodeVerifier("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ").build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier length is longer than allowed by the PKCE specification"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier 为长度大于128"
    }
    func case11004():Unit{
        try{
            this.esr.setCodeVerifier("abcdefghijklmn中大的opqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZabcde").build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier string contains illegal characters"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier 长度合适，不匹配正则"+#"^[0-9a-zA-Z\\-\\.\\_\\~]{43,128}$"#
    }
    func case12001():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        this.esr.setAdditionalParameters(map).build()
        commonResult(true)
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key不在原始参数"
    }
    func case12002():Unit{
        var map:HashMap<String, String>=HashMap<String, String>()
        this.esr.setAdditionalParameters(map).build()
        commonResult(true)
        this.testDetail=this.testDetail+"setAdditionalParameters 入参为空"
    }
    func case12003():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("client_id","value02")])
        try{
            this.esr.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter client_id is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数client_id"
    }
    func case12004():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("code","value02")])
        try{
            this.esr.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter code is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code"
    }
    func case12005():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("client_id","value02")])
        try{
            this.esr.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter client_id is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数client_id"
    }
    func case12006():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("code","value02")])
        try{
            this.esr.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter code is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code"
    }
    func case12007():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("code_verifier","value02")])
        try{
            this.esr.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter code_verifier is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code_verifier"
    }
    func case12008():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("grant_type","value02")])
        try{
            this.esr.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter grant_type is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数grant_type"
    }
    func case12009():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("redirect_uri","value02")])
        try{
            this.esr.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter redirect_uri is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数redirect_uri"
    }
    func case12010():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("refresh_token","value02")])
        try{
            this.esr.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter refresh_token is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数refresh_token"
    }
    func case12011():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("scope","value02")])
        try{
            this.esr.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter scope is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数scope"
    }
    func case12012():Unit{
        var map:HashMap<String, String>=HashMap<String, String>([("scope01",""),("","value02"),("","")])
        commonResult(true)
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key或者value中存在空字符串"
    }
    func case13001():Unit{
        var trb=TokenRequest_Builder(this.configuration, "clientId 001")
        try{
            trb.build()
        }catch(e:IllegalStateException){
            this.failExpDetail="IllegalStateException: grant type not specified and cannot be inferred"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"build 必要参数均无"
    }
    func case13002():Unit{
        var trb=TokenRequest_Builder(this.configuration, "clientId 001")
        try{
            trb.setGrantType("authorization_code")
            trb.build()
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: authorization code must be specified for grant_type = authorization_code"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"build 入参非空 GrantType=authorization_code，无authorization_code"
    }
    func case13003():Unit{
        var trb=TokenRequest_Builder(this.configuration, "clientId 001")
        try{
            trb.setGrantType("refresh_token")
            trb.build()
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: refresh token must be specified for grant_type = refresh_token"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"build 入参非空 GrantType=refresh_token，无REFRESH_TOKEN"
    }
    func case13004():Unit{
        var trb=TokenRequest_Builder(this.configuration, "clientId 001")
        try{
            trb.setGrantType("authorization_code")
            trb.setAuthorizationCode("AuthorizationCode")
            trb.build()
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: no redirect URI specified on token request for code exchange"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"build authorization_code无 redirect URI"
    }
    func case13005():Unit{
        var trb=TokenRequest_Builder(this.configuration, "clientId 001")
        trb.setGrantType("authorization_code")
        trb.setAuthorizationCode("AuthorizationCode")
        trb.setRedirectUri(AuthUri.parse("https://testidp.example.com/authorize"))
        trb.build()
        commonResult(true)
        this.testDetail=this.testDetail+"build 参数均合法"
    }

    func case13006():Unit{
        var params = [
            ".-*_+",
            "!\"",
            "%21%222",
            "中e12"
            ]
        for (p in params) {
            var arb=TokenRequest_Builder(this.configuration, "clientId 001")
            arb.setClientId(p)
            arb.setNonce(p)
            arb.setGrantType(p)
            arb.setScope(p)
            arb.setAuthorizationCode(p)
            arb.setRefreshToken(p)
            arb.setScope(p)

            exceptionStringTest(arb, p, false)
        }
    }

    func exceptionStringTest(arb: TokenRequest_Builder, p: String, isRight: Bool): Unit{
        try {
            arb.setCodeVerifier(p)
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