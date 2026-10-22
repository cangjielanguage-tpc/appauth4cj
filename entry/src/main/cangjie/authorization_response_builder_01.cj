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

@Entry
@Component
class TestAuthorizationResponseBuilder01 {
    @State
    var title: String = "AuthorizationResponseBuilder_01"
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
                ("case3 001",this.case3001),("case3 002",this.case3002),
                ("case4 001",this.case4001),("case4 002",this.case4002),
                ("case5 001",this.case5001),("case5 002",this.case5002),
                ("case6 001",this.case6001),("case6 002",this.case6002),
                ("case7 001",this.case7001),("case7 002",this.case7002),
                ("case8 001",this.case8001),("case8 002",this.case8002),
                ("case9 001",this.case9001),("case9 002",this.case9002)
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
        this.testDetail=this.testDetail+"AuthorizationResponse_Builder初始化: 成功即可"
    }
    func case2001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        try{
            arrespb.fromUri(registrationEndpoint)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: state cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"fromUri: 不设置其他必要参数"
    }
    func case3001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        try{
            arrespb.setState("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: state cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setState: 入参为空"
    }
    func case3002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setState("State 001")
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setState: 入参非空"
    }
    func case4001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        try{
            var arrespb=AuthorizationResponse_Builder(arreq)
            arrespb.setTokenType("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: tokenType cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setTokenType: 入参为空"
    }
    func case4002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setTokenType("TokenType 001")
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setTokenType: 入参非空"
    }
    func case5001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        try{
            arrespb.setAuthorizationCode("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: authorizationCode cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAuthorizationCode: 入参为空"
    }
    func case5002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setAuthorizationCode: 入参非空"
    }
    func case6001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        try{
            arrespb.setAccessToken("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: accessToken cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAccessToken: 入参为空"
    }
    func case6002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setAccessToken("AccessToken 001")
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setAccessToken: 入参非空"
    }
    func case7001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setAccessTokenExpiresIn(-1)
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setAccessTokenExpiresIn: 负数 "
    }
    func case7002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setAccessTokenExpiresIn(10)
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setAccessTokenExpiresIn: 正数"
    }
    func case8001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setAccessTokenExpirationTime(-1)
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setAccessTokenExpirationTime: 负数"
    }
    func case8002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setAccessTokenExpirationTime(10)
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setAccessTokenExpirationTime: 正数"
    }
    func case9001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        try{
            arrespb.setIdToken("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: idToken cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setIdToken: 入参非空"
    }
    func case9002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setIdToken("IdToken 001")
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setIdToken: 入参非空"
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
