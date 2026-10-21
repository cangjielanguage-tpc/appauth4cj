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
import appauth.RegistrationResponse_Builder
import std.collection.HashMap
import std.collection.ArrayList
import appauth.AuthUri
import appauth.RegistrationRequest_Builder
import appauth.MissingArgumentException
import ohos.hilog.Hilog

@Entry
@Component
class TestRegistrationResponseBuilder02 {
    @State  var title: String = "RegistrationResponse_Builder 02"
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
                ("case8 001",this.case8001),("case8 002",this.case8002),("case8 003",this.case8003),
                ("case8 004",this.case8004),
                ("case8 005",this.case8005),("case8 006",this.case8006),("case8 007",this.case8007),
                ("case8 008",this.case8008),("case8 009",this.case8009),
                ("case9 001",this.case9001),("case9 002",this.case9002),("case9 003",this.case9003),
                ("case10 001",this.case10001),("case10 002",this.case10002),("case10 003",this.case10003),
                ("case10 004",this.case10004),("case10 005",this.case10005),("case10 006",this.case10006)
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
    func case8001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        rrspb.setAdditionalParameters(map).build()
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key不在原始参数"
    }
    func case8002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var map:HashMap<String, String>=HashMap<String, String>()
        rrspb.setAdditionalParameters(map).build()
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参为空"
    }
    func case8003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var map:HashMap<String, String>=HashMap<String, String>([("client_id","value02")])
        try{
            rrspb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter client_id is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数client_id"
    }
    func case8004():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var map:HashMap<String, String>=HashMap<String, String>([("client_secret","value02")])
        try{
            rrspb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter client_secret is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code"
    }
    func case8005():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var map:HashMap<String, String>=HashMap<String, String>([("client_secret_expires_at","value02")])
        try{
            rrspb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter client_secret_expires_at is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数client_id"
    }
    func case8006():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var map:HashMap<String, String>=HashMap<String, String>([("registration_access_token","value02")])
        try{
            rrspb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter registration_access_token is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code"
    }
    func case8007():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var map:HashMap<String, String>=HashMap<String, String>([("registration_client_uri","value02")])
        try{
            rrspb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter registration_client_uri is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code_verifier"
    }
    func case8008():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var map:HashMap<String, String>=HashMap<String, String>([("client_id_issued_at","value02")])
        try{
            rrspb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter client_id_issued_at is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数grant_type"
    }
    func case8009():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        var map:HashMap<String, String>=HashMap<String, String>([("token_endpoint_auth_method","value02")])
        try{
            rrspb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter token_endpoint_auth_method is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数redirect_uri"
    }

    func case9001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        try{
            RegistrationResponse_Builder(rreq).fromResponseJsonString("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: json cannot be null or empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"fromResponseJsonString: 入参为空"
    }
    func case9002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        try{
            RegistrationResponse_Builder(rreq).fromResponseJsonString("${JsonString("ABC").toJsonString()}")
            commonResult(false)
        }catch(e:JsonException){
            this.failExpDetail="JsonException: Fail to convert to JsonObject"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"fromResponseJsonString: 入参非空,但非JsonObject"
    }

    func case9003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var jsonobject:JsonObject=JsonObject()
        jsonobject.put("client_id",JsonString("client_id 001"))
        jsonobject.put("client_id_issued_at",JsonInt(1))
        jsonobject.put("client_secret",JsonString("client_secret 001"))
        jsonobject.put("client_secret_expires_at",JsonInt(2))
        RegistrationResponse_Builder(rreq).fromResponseJsonString("${jsonobject.toJsonString()}")
        commonResult(true)
        this.testDetail=this.testDetail+"fromResponseJsonString: 入参非空,且可以正常转化为JsonObject"
    }
    func case10001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var jsonobject:JsonObject=JsonObject()
        jsonobject.put("client_id",JsonString("client_id 001"))
        jsonobject.put("client_id_issued_at",JsonInt(1))
        jsonobject.put("client_secret",JsonString("client_secret 001"))
        try{
            RegistrationResponse_Builder(rreq).fromResponseJson(jsonobject)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Missing mandatory registration field: client_secret_expires_at"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"fromResponseJson: 有 client_secret 无client_secret_expires_at"
    }
    func case10002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var jsonobject:JsonObject=JsonObject()
        jsonobject.put("client_id",JsonString("client_id 001"))
        jsonobject.put("client_id_issued_at",JsonInt(1))
        jsonobject.put("client_secret",JsonString("client_secret 001"))
        jsonobject.put("client_secret_expires_at",JsonInt(2))
        jsonobject.put("registration_access_token",JsonString("registration_access_token 001"))
        try{
            RegistrationResponse_Builder(rreq).fromResponseJson(jsonobject)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Missing mandatory registration field: registration_client_uri"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"fromResponseJson: 有 registration_access_token 无 registration_client_uri"
    }
    func case10003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var jsonobject:JsonObject=JsonObject()
        jsonobject.put("client_id",JsonString("client_id 001"))
        jsonobject.put("client_id_issued_at",JsonInt(1))
        jsonobject.put("client_secret",JsonString("client_secret 001"))
        jsonobject.put("client_secret_expires_at",JsonInt(2))
        jsonobject.put("registration_client_uri",JsonString("registration_client_uri 001"))
        try{
            RegistrationResponse_Builder(rreq).fromResponseJson(jsonobject)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Missing mandatory registration field: registration_access_token"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"fromResponseJson: 有 registration_client_uri 无 registration_access_token"
    }
    func case10004():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var jsonobject:JsonObject=JsonObject()
        jsonobject.put("client_id",JsonString("client_id 001"))
        jsonobject.put("client_id_issued_at",JsonInt(1))
        jsonobject.put("client_secret",JsonString("client_secret 001"))
        jsonobject.put("client_secret_expires_at",JsonInt(2))
        var rrespbNew=RegistrationResponse_Builder(rreq).fromResponseJson(jsonobject)
        var rresp=rrespbNew.build()
        var expStr=#"{"request":{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}},"client_id":"client_id 001","client_id_issued_at":1,"client_secret":"client_secret 001","client_secret_expires_at":2,"additionalParameters":{}}"#
        commonResult(rresp.jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"fromResponseJson: 无 registration_client_uri 无 registration_access_token"
    }
    func case10005():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var jsonobject:JsonObject=JsonObject()
        jsonobject.put("client_id",JsonString("client_id 001"))
        jsonobject.put("client_id_issued_at",JsonInt(1))
        jsonobject.put("client_secret",JsonString("client_secret 001"))
        jsonobject.put("client_secret_expires_at",JsonInt(2))
        jsonobject.put("registration_access_token",JsonString("registration_access_token 001"))
        jsonobject.put("registration_client_uri",JsonString("registration_client_uri 001"))
        jsonobject.put("token_endpoint_auth_method",JsonString("token_endpoint_auth_method 001"))
        var rrespbNew=RegistrationResponse_Builder(rreq).fromResponseJson(jsonobject)
        var rresp=rrespbNew.build()
        var expStr=#"{"request":{"redirect_uris":["http://test.openid.com/o/oauth/postLogoutRedirectUri","https://testidp.example.com/authorizationEndpoint"],"application_type":"native","response_types":[],"grant_types":[],"jwks":{},"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"additionalParameters":{}},"client_id":"client_id 001","client_id_issued_at":1,"client_secret":"client_secret 001","client_secret_expires_at":2,"registration_access_token":"registration_access_token 001","registration_client_uri":"registration_client_uri 001","token_endpoint_auth_method":"token_endpoint_auth_method 001","additionalParameters":{}}"#
        commonResult(rresp.jsonSerializeString(),expStr)
        this.testDetail=this.testDetail+"fromResponseJson: 有 registration_client_uri 有 registration_access_token"
    }

    func case10006():Unit{
        var params = [
            ".-*_+",
            "!\"",
            "%21%222",
            "中e12"
            ]
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()

        for (p in params) {
            var arrespb=RegistrationResponse_Builder(rreq)

            arrespb.setClientId(p)
            arrespb.setClientSecret(p)
            arrespb.setRegistrationAccessToken(p)
            arrespb.setTokenEndpointAuthMethod(p)
        }

        commonResult(true)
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