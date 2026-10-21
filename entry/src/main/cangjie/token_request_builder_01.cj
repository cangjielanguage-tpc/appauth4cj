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
class TestTokenRequestBuilder01 {
    @State  var title: String = "TokenRequest_Builder 01"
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
                ("case1 001",this.case1001),("case1 002",this.case1002),
                ("case2 001",this.case2001),
                ("case3 001",this.case3001),("case3 002",this.case3002),
                ("case4 001",this.case4001),("case4 002",this.case4002),
                ("case5 001",this.case5001),("case5 002",this.case5002),
                ("case6 001",this.case6001),("case6 002",this.case6002),
                ("case7 001",this.case7001),("case7 002",this.case7002),("case7 003",this.case7003),
                ("case8 001",this.case8001),("case8 002",this.case8002),
                ("case9 001",this.case9001),("case9 002",this.case9002),
                ("case10 001",this.case10001),("case10 002",this.case10002)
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
        try{
            TokenRequest_Builder(this.configuration,"")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: clientId cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"初始化：clientId为空"
    }
    func case1002():Unit{
        var trb=TokenRequest_Builder(this.configuration,"Client 001")
        commonResult(true)
        this.testDetail=this.testDetail+"初始化：clientId非空"
    }
    func case2001():Unit{
        this.esr.setConfiguration(this.configuration).build()
        commonResult(true)
        this.testDetail=this.testDetail+"setConfiguration 设置"
    }
    func case3001():Unit{
        try{
            this.esr.setClientId("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: clientId cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setClientId 为空"
    }
    func case3002():Unit{
        this.esr.setClientId("ClientId 005")
        commonResult(true)
        this.testDetail=this.testDetail+"setClientId 非空"
    }
    func case4001():Unit{
        this.esr.setNonce("")
        commonResult(true)
        this.testDetail=this.testDetail+"setNonce 为空"
    }
    func case4002():Unit{
        this.esr.setNonce("Nonce")
        commonResult(true)
        this.testDetail=this.testDetail+"setNonce 为Nonce"
    }
    func case5001():Unit{
        try{
            this.esr.setGrantType("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: grantType cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setGrantType 为空"
    }
    func case5002():Unit{
        this.esr.setGrantType("GrantType")
        commonResult(true)
        this.testDetail=this.testDetail+"setGrantType 为GrantType"
    }
    func case6001():Unit{
        this.esr.setRedirectUri(AuthUri.parse("http://www.baidu.com"))
        commonResult(true)
        this.testDetail=this.testDetail+"setRedirectUri 为Uri"
    }
    func case6002():Unit{
        try{
            this.esr.setRedirectUri(AuthUri.parse("www.baidu.com"))
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: redirectUri must have a scheme"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setRedirectUri 为Uri协议为空"
    }
    func case7001():Unit{
        this.esr.setScope("")
        commonResult(true)
        this.testDetail=this.testDetail+"setScope 为空"
    }
    func case7002():Unit{
        this.esr.setScope("ABC EFG")
        commonResult(true)
        this.testDetail=this.testDetail+"setScope 为非法"
    }
    func case7003():Unit{
        this.esr.setScope("ABC + EFG+ wxh")
        commonResult(true)
        this.testDetail=this.testDetail+"setScope 为合法"
    }
    func case8001():Unit{
        var scopes:Array<String>=["a","b","c","d e"]
        this.esr.setScopes(scopes)
        commonResult(true)
        this.testDetail=this.testDetail+"setScopes 为非空数组"
    }
    func case8002():Unit{
        var scopes:Array<String>=[]
        this.esr.setScopes(scopes)
        commonResult(true)
        this.testDetail=this.testDetail+"setScopes 为空数组"
    }
    func case9001():Unit{
        try{
            this.esr.setAuthorizationCode("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: authorizationCode cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAuthorizationCode 为空"
    }
    func case9002():Unit{
        this.esr.setAuthorizationCode("AuthorizationCode").build()
        commonResult(true)
        this.testDetail=this.testDetail+"setAuthorizationCode 为AuthorizationCode"
    }
    func case10001():Unit{
        try{
            this.esr.setRefreshToken("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: refreshToken cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setRefreshToken 为空"
    }
    func case10002():Unit{
        this.esr.setRefreshToken("RefreshToken").build()
        commonResult(true)
        this.testDetail=this.testDetail+"setRefreshToken 为RefreshToken"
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


