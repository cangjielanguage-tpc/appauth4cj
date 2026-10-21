/**
 * Created on 2025/10/14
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
import appauth.AuthUri
import appauth.RegistrationRequest_Builder
import std.collection.ArrayList
import ohos.hilog.Hilog
import appauth.RegistrationRequest
import appauth.RegistrationResponse_Builder
import appauth.RegistrationResponse

@Entry
@Component
class TestRegistrationResponse01 {
    @State  var title: String = "RegistrationResponse 01"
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
                ("case2 001",this.case2001),("case2 002",this.case2002),("case2 003",this.case2003),
                ("case3 001",this.case3001),("case3 002",this.case3002),("case3 003",this.case3003),
                ("case4 001",this.case4001),("case4 002",this.case4002),("case4 003",this.case4003),("case4 004",case4004)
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
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var rresp=rrspb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}}"#
        commonResult(rreq.jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"toJsonString: 无多余参数设置"
    }
    func case1002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setConfiguration(this.configuration)
        rreqb.name(redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setResponseTypeValues(responseTypeValues)
        var grantTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setGrantTypeValues(grantTypeValues)
        rreqb.setSubjectType("")
        rreqb.setJwksUri(endSessionEndpoint)
        rreqb.setJwks(JsonObject())
        rreqb.setTokenEndpointAuthenticationMethod("")
        var map:HashMap<String, String>=HashMap<String, String>()
        rreqb.setAdditionalParameters(map).build()
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks_uri":"https://testidp.example.com/endSessionEndpoint","jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}}"#
        commonResult(rreq.jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"toJsonString: 参数均设置，存在为空"
    }
    func case1003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setConfiguration(this.configuration)
        rreqb.name(redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>(["responseTypeValues01","responseTypeValues02","responseTypeValues03"])
        rreqb.setResponseTypeValues(responseTypeValues)
        var grantTypeValues: ArrayList<String>=ArrayList<String>(["grantTypeValues01","grantTypeValues02","grantTypeValues03"])
        rreqb.setGrantTypeValues(grantTypeValues)
        rreqb.setSubjectType("SubjectType")
        rreqb.setJwksUri(endSessionEndpoint)
        rreqb.setJwks(JsonObject(HashMap<String,JsonValue>([("Jwk01",JsonInt(1)),("Jwk02",JsonInt(2)),("Jwk03",JsonInt(3))])))
        rreqb.setTokenEndpointAuthenticationMethod("TokenEndpointAuthenticationMethod")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        rreqb.setAdditionalParameters(map).build()
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":["responseTypeValues01","responseTypeValues02","responseTypeValues03"],"grant_types":["grantTypeValues01","grantTypeValues02","grantTypeValues03"],"subject_type":"SubjectType","jwks_uri":"https://testidp.example.com/endSessionEndpoint","jwks":{"Jwk01":1,"Jwk02":2,"Jwk03":3},"token_endpoint_auth_method":"TokenEndpointAuthenticationMethod","configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResult(rreq.jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"toJsonString: 参数均设置，均不为空"
    }
    func case2001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}}"#
        commonResult(rreq.jsonSerialize().toString(),expStr)
        this.testDetail=this.testDetail+"jsonSerialize: 无多余参数设置"
    }
    func case2002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setConfiguration(this.configuration)
        rreqb.name(redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setResponseTypeValues(responseTypeValues)
        var grantTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setGrantTypeValues(grantTypeValues)
        rreqb.setSubjectType("")
        rreqb.setJwksUri(endSessionEndpoint)
        rreqb.setJwks(JsonObject())
        rreqb.setTokenEndpointAuthenticationMethod("")
        var map:HashMap<String, String>=HashMap<String, String>()
        rreqb.setAdditionalParameters(map).build()
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks_uri":"https://testidp.example.com/endSessionEndpoint","jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}}"#
        commonResult(rreq.jsonSerialize().toString(),expStr)
        this.testDetail=this.testDetail+"jsonSerialize: 参数均设置：存在部分为空"
    }
    func case2003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setConfiguration(this.configuration)
        rreqb.name(redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>(["responseTypeValues01","responseTypeValues02","responseTypeValues03"])
        rreqb.setResponseTypeValues(responseTypeValues)
        var grantTypeValues: ArrayList<String>=ArrayList<String>(["grantTypeValues01","grantTypeValues02","grantTypeValues03"])
        rreqb.setGrantTypeValues(grantTypeValues)
        rreqb.setSubjectType("SubjectType")
        rreqb.setJwksUri(endSessionEndpoint)
        rreqb.setJwks(JsonObject(HashMap<String,JsonValue>([("Jwk01",JsonInt(1)),("Jwk02",JsonInt(2)),("Jwk03",JsonInt(3))])))
        rreqb.setTokenEndpointAuthenticationMethod("TokenEndpointAuthenticationMethod")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        rreqb.setAdditionalParameters(map).build()
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":["responseTypeValues01","responseTypeValues02","responseTypeValues03"],"grant_types":["grantTypeValues01","grantTypeValues02","grantTypeValues03"],"subject_type":"SubjectType","jwks_uri":"https://testidp.example.com/endSessionEndpoint","jwks":{"Jwk01":1,"Jwk02":2,"Jwk03":3},"token_endpoint_auth_method":"TokenEndpointAuthenticationMethod","configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResult(rreq.jsonSerialize().toString(),expStr)
        this.testDetail=this.testDetail+"jsonSerialize: 参数均设置，均不为空"
    }
    func case3001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}}"#
        commonResult(rreq.jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"jsonSerializeString: 无多余参数设置"
    }
    func case3002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setConfiguration(this.configuration)
        rreqb.name(redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setResponseTypeValues(responseTypeValues)
        var grantTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setGrantTypeValues(grantTypeValues)
        rreqb.setSubjectType("")
        rreqb.setJwksUri(endSessionEndpoint)
        rreqb.setJwks(JsonObject())
        rreqb.setTokenEndpointAuthenticationMethod("")
        var map:HashMap<String, String>=HashMap<String, String>()
        rreqb.setAdditionalParameters(map).build()
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks_uri":"https://testidp.example.com/endSessionEndpoint","jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}}"#
        commonResult(rreq.jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"jsonSerializeString: 参数均设置：存在部分为空"
    }
    func case3003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setConfiguration(this.configuration)
        rreqb.name(redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>(["responseTypeValues01","responseTypeValues02","responseTypeValues03"])
        rreqb.setResponseTypeValues(responseTypeValues)
        var grantTypeValues: ArrayList<String>=ArrayList<String>(["grantTypeValues01","grantTypeValues02","grantTypeValues03"])
        rreqb.setGrantTypeValues(grantTypeValues)
        rreqb.setSubjectType("SubjectType")
        rreqb.setJwksUri(endSessionEndpoint)
        rreqb.setJwks(JsonObject(HashMap<String,JsonValue>([("Jwk01",JsonInt(1)),("Jwk02",JsonInt(2)),("Jwk03",JsonInt(3))])))
        rreqb.setTokenEndpointAuthenticationMethod("TokenEndpointAuthenticationMethod")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        rreqb.setAdditionalParameters(map).build()
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":["responseTypeValues01","responseTypeValues02","responseTypeValues03"],"grant_types":["grantTypeValues01","grantTypeValues02","grantTypeValues03"],"subject_type":"SubjectType","jwks_uri":"https://testidp.example.com/endSessionEndpoint","jwks":{"Jwk01":1,"Jwk02":2,"Jwk03":3},"token_endpoint_auth_method":"TokenEndpointAuthenticationMethod","configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResult(rreq.jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"jsonSerializeString: 参数均设置，均不为空"
    }
    func case4001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}}"#
        commonResult(RegistrationRequest.jsonDeserialize(rreq.jsonSerialize()).jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"jsonDeserialize: 无多余参数设置"
    }
    func case4002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setConfiguration(this.configuration)
        rreqb.name(redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setResponseTypeValues(responseTypeValues)
        var grantTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setGrantTypeValues(grantTypeValues)
        rreqb.setSubjectType("")
        rreqb.setJwksUri(endSessionEndpoint)
        rreqb.setJwks(JsonObject())
        rreqb.setTokenEndpointAuthenticationMethod("")
        var map:HashMap<String, String>=HashMap<String, String>()
        rreqb.setAdditionalParameters(map).build()
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks_uri":"https://testidp.example.com/endSessionEndpoint","jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}}"#
        commonResult(RegistrationRequest.jsonDeserialize(rreq.jsonSerialize()).jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"jsonDeserialize: 参数均设置：存在部分为空"
    }
    func case4003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setConfiguration(this.configuration)
        rreqb.name(redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>(["responseTypeValues01","responseTypeValues02","responseTypeValues03"])
        rreqb.setResponseTypeValues(responseTypeValues)
        var grantTypeValues: ArrayList<String>=ArrayList<String>(["grantTypeValues01","grantTypeValues02","grantTypeValues03"])
        rreqb.setGrantTypeValues(grantTypeValues)
        rreqb.setSubjectType("SubjectType")
        rreqb.setJwksUri(endSessionEndpoint)
        rreqb.setJwks(JsonObject(HashMap<String,JsonValue>([("Jwk01",JsonInt(1)),("Jwk02",JsonInt(2)),("Jwk03",JsonInt(3))])))
        rreqb.setTokenEndpointAuthenticationMethod("TokenEndpointAuthenticationMethod")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        rreqb.setAdditionalParameters(map).build()
        var rreq=rreqb.build()
        var expStr:String=#"{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":["responseTypeValues01","responseTypeValues02","responseTypeValues03"],"grant_types":["grantTypeValues01","grantTypeValues02","grantTypeValues03"],"subject_type":"SubjectType","jwks_uri":"https://testidp.example.com/endSessionEndpoint","jwks":{"Jwk01":1,"Jwk02":2,"Jwk03":3},"token_endpoint_auth_method":"TokenEndpointAuthenticationMethod","configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResult(RegistrationRequest.jsonDeserialize(rreq.jsonSerialize()).jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"jsonDeserialize: 参数均设置，均不为空"
    }

    func case4004(): Unit{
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
            RegistrationResponse.jsonDeserialize("")
            commonResult(false)
        } catch (e: NoneValueException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResult(true)
        }
    }

    func exceptionStringTest(s: String, isRight: Bool): Unit{
        try {
            RegistrationResponse.jsonDeserialize(s)
            commonResult(isRight)
        } catch (e: JsonException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResult(!isRight)
        }
    }

    func commonResult<T>(actString:T,expString:T): Unit where T <: ToString & Equatable<T>{
        Hilog.error(222, "commonResult", "actString-----> ${actString}")
        Hilog.error(222, "commonResult", "expString-----> ${expString}")
        this.result="测试结果：${actString==expString}"
        if(actString!=expString){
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
