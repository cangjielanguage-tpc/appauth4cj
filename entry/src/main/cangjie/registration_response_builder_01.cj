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
class TestRegistrationResponseBuilder01 {
    @State  var title: String = "RegistrationResponse_Builder 01"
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
                ("case2 001",this.case2001),("case2 002",this.case2002),
                ("case3 001",this.case3001),("case3 002",this.case3002),("case3 003",this.case3003),
                ("case4 001",this.case4001),("case4 002",this.case4002),("case4 003",this.case4003),
                ("case5 001",this.case5001),("case5 002",this.case5002),
                ("case6 001",this.case6001),("case6 002",this.case6002),
                ("case7 001",this.case7001)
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
        rrspb.setRequest(rreq)
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setRequest: 设置成功即可"
    }
    func case2001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        try{
            rrspb.setClientId("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: client ID cannot be null or empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setClientId: 入参为空"
    }
    func case2002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setClientId("ClientId RegistrationResponse_Builder")
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setClientId: 入参非空"
    }
    func case3001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setClientIdIssuedAt(-1)
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setClientIdIssuedAt: -1"
    }
    func case3002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setClientIdIssuedAt(0)
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setClientIdIssuedAt: 0"
    }
    func case3003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setClientIdIssuedAt(10)
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setClientIdIssuedAt: 10"
    }

    func case4001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setClientSecretExpiresAt(-1)
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setClientSecretExpiresAt: -1"
    }
    func case4002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setClientSecretExpiresAt(0)
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setClientSecretExpiresAt: 0"
    }
    func case4003():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setClientSecretExpiresAt(10)
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setClientSecretExpiresAt: 10"
    }

    func case5001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setRegistrationAccessToken("")
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setRegistrationAccessToken: 入参为空"
    }
    func case5002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setRegistrationAccessToken("RegistrationAccessToken RegistrationResponse_Builder")
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setRegistrationAccessToken: 入参非空"
    }

    func case6001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setTokenEndpointAuthMethod("")
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setTokenEndpointAuthMethod: 入参为空"
    }
    func case6002():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        rrspb.setTokenEndpointAuthMethod("RegistrationAccessToken RegistrationResponse_Builder")
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setTokenEndpointAuthMethod: 入参非空"
    }

    func case7001():Unit{
        var redirectUri:ArrayList<AuthUri>=ArrayList<AuthUri>([postLogoutRedirectUri,authorizationEndpoint])
        var rreqb=RegistrationRequest_Builder(this.configuration,redirectUri)
        var rreq=rreqb.build()
        var rrspb=RegistrationResponse_Builder(rreq)
        let registrationClientUri=AuthUri.parse("https://testidp.example.com/registrationClientUri")
        rrspb.setRegistrationClientUri(registrationClientUri)
        commonResult(true)
        rrspb.build()
        this.testDetail=this.testDetail+"setRegistrationClientUri: 设置成功即可"
    }
    func commonResult<T>(actString:T,expString:T): Unit where T <: ToString & Equatable<T>{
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
