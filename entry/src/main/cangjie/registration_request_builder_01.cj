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

@Entry
@Component
class TestRegistrationRequest_Builder01 {
    @State  var title: String = "RegistrationRequest_Builder 01"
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
                ("case1 001",this.case1001),("case1 002",this.case1002),
                ("case2 001",this.case2001),
                ("case3 001",this.case3001),("case3 002",this.case3002),
                ("case4 001",this.case4001),("case4 002",this.case4002),
                ("case5 001",this.case5001),("case5 002",this.case5002),
                ("case6 001",this.case6001),("case6 002",this.case6002),
                ("case7 001",this.case7001),//("case7 002",this.case7002),("case7 003",this.case7003),
                ("case8 001",this.case8001),("case8 002",this.case8002),
                ("case9 001",this.case9001),("case9 002",this.case9002),
                ("case10 001",this.case10001),("case10 002",this.case10002),("case10 003",this.case10003),
                ("case10 004",this.case10004),("case10 005",this.case10005),
                ("case10 006",this.case10006),("case10 007",this.case10007),("case10 008",this.case10008),
                ("case10 009",this.case10009),("case10 010",this.case10010),("case10 011",this.case10011)
            ]
    }

    func build() {
        Column {
            Text(this.title).fontSize(22).fontWeight(FontWeight.Bold).textAlign(TextAlign.Center)
            Divider().backgroundColor(Color.BLACK).height(2)
            Text("当前页面用例个数： ${this.cases.size}").fontSize(16)
            Scroll(){
                Flex(FlexParams(direction: FlexDirection.Column,alignItems: ItemAlign.Center,justifyContent: FlexAlign.Center)) {
                        Column(){
                           ForEach(this.cases,itemGeneratorFunc: {
                                item: (String,()->Unit),idx:Int64 =>
                                     Button(item[0]).width(100.percent).height(25).fontSize(10).margin(top: 3).onClick({evt =>
                                        this.initParam()
                                        this.caseName=this.caseName+item[0]
                                        item[1]()
                                        Router.push(url: "TestResult",params:this.getParams())
                                    })
                           })
                           Text("已经到底部啦").fontSize(20).fontColor(Color.GRAY).height(50)
                       }
                }
            }.padding(5).margin(bottom: 10)
        }.width(100.percent).alignItems(HorizontalAlign.Start).margin(1)
    }
    func case1001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>()
        try{
            var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: redirectUriValues cannot be null"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"初始化: redirectUri数组为空"
    }
    func case1002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"初始化: redirectUri数组非空"
    }
    func case2001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setConfiguration(this.configuration)
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setConfiguration: 设置成功即可"
    }
    func case3001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        redirectUri=ArrayList<AuthUri>()
        try{
            rreqb.name(redirectUri)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: redirectUriValues cannot be null"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"name: 入参为空数组"
    }
    func case3002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.name(redirectUri)
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"name: 入参非空数组"
    }
    func case4001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setResponseTypeValues(responseTypeValues)
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setResponseTypeValues: 设置空序列"
    }
    func case4002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var responseTypeValues: ArrayList<String>=ArrayList<String>(["responseTypeValues01","responseTypeValues02","responseTypeValues03"])
        rreqb.setResponseTypeValues(responseTypeValues)
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setResponseTypeValues: 设置非空序列"
    }
    func case5001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var grantTypeValues: ArrayList<String>=ArrayList<String>()
        rreqb.setGrantTypeValues(grantTypeValues)
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setGrantTypeValues: 设置空序列"
    }
    func case5002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var grantTypeValues: ArrayList<String>=ArrayList<String>(["grantTypeValues01","grantTypeValues02","grantTypeValues03"])
        rreqb.setGrantTypeValues(grantTypeValues)
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setGrantTypeValues: 设置非空序列"
    }
    func case6001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setSubjectType("")
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setSubjectType: 入参为空"
    }
    func case6002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setSubjectType("SubjectType")
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setSubjectType: 入参非空"
    }
    func case7001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setJwksUri(endSessionEndpoint)
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setJwksUri: 入参为空"
    }
    func case8001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setJwks(JsonObject())
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setJwks: JsonObject为空"
    }
    func case8002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setJwks(JsonObject(HashMap<String,JsonValue>([("Jwk01",JsonInt(1)),("Jwk02",JsonInt(2)),("Jwk03",JsonInt(3))])))
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setJwks: JsonObject非空"
    }
    func case9001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setTokenEndpointAuthenticationMethod("")
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setTokenEndpointAuthenticationMethod: 入参为空"
    }
    func case9002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        rreqb.setTokenEndpointAuthenticationMethod("TokenEndpointAuthenticationMethod")
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setTokenEndpointAuthenticationMethod: 入参为空"
    }

    func case10001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        rreqb.setAdditionalParameters(map).build()
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key不在原始参数"
    }
    func case10002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>()
        rreqb.setAdditionalParameters(map).build()
        commonResult(true)
        rreqb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参为空"
    }
    func case10003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>([("redirect_uris","value02")])
        try{
            rreqb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter redirect_uris is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数redirect_uris"
    }
    func case10004():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>([("response_types","value02")])
        try{
            rreqb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter response_types is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数response_types"
    }
    func case10005():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>([("grant_types","value02")])
        try{
            rreqb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter grant_types is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数grant_types"
    }
    func case10006():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>([("application_type","value02")])
        try{
            rreqb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter application_type is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数application_type"
    }
    func case10007():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>([("subject_type","value02")])
        try{
            rreqb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter subject_type is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数subject_type"
    }
    func case10008():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>([("jwks_uri","value02")])
        try{
            rreqb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter jwks_uri is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数jwks_uri"
    }
    func case10009():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>([("jwks","value02")])
        try{
            rreqb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter jwks is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数jwks"
    }
    func case10010():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var map:HashMap<String, String>=HashMap<String, String>([("token_endpoint_auth_method","value02")])
        try{
            rreqb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter token_endpoint_auth_method is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数token_endpoint_auth_method"
    }

    func case10011():Unit{
        var params = [
            ".-*_+",
            "!\"",
            "%21%222",
            "中e12"
            ]
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        for (p in params) {
            var arb=RegistrationRequest_Builder(this.configuration,redirectUri)
            arb.setSubjectType(p)
            arb.setTokenEndpointAuthenticationMethod(p)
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
