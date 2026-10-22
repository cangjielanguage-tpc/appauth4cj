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
import appauth.EndSessionResponse

@Entry
@Component
class TestEndSessionResponse01 {
    @State
    var title: String = "EndSessionResponse 01"
    @State  var result: String = "测试结果: "
    @State  var caseName: String = "Init"
    @State  var testDetail: String = "测试内容： "
    @State  var failMsg: String = "实际异常: "
    @State  var failMsgExp: String = "预期异常信息: "
    @State  var failExpDetail: String = ""
    @State  var actDetail: String ="真实结果："
    @State  var configuration:AuthorizationServiceConfiguration=getAuthorizationServiceConfiguration()
    @State  var cases:Array<(String,()->Unit)>=[]
    @State  var esreqb:EndSessionRequest_Builder=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())

    protected func aboutToAppear() {
        this.cases=[
                ("case1 001",this.case1001),
                ("case2 001",this.case2001),("case2 002",this.case2002),
                ("case3 001",this.case3001),("case3 002",this.case3002),
                ("case4 001",this.case4001),("case4 002",this.case4002),("case4 003",this.case4003),
                ("case4 004",this.case4004),("case4 005",this.case4005),
                ("case5 001",this.case5001),("case5 002",this.case5002),("case5 003",this.case5003),
                ("case5 004",this.case5004),("case5 005",this.case5005),("case5 006",this.case5006)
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
        commonResult(EndSessionResponse.EXTRA_RESPONSE,"net.openid.appauth.EndSessionResponse")
        this.testDetail=this.testDetail+"EndSessionResponse.EXTRA_RESPONSE 默认值"
    }
    func case2001():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esrespb:EndSessionResponse=EndSessionResponse(this.esreqb.build(),"")
        commonResult(esrespb.getState(),"")
        this.testDetail=this.testDetail+"getState() 获取为空"
    }
    func case2002():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esrespb:EndSessionResponse=EndSessionResponse(this.esreqb.build(),"State 001")
        commonResult(esrespb.getState(),"State 001")
        this.testDetail=this.testDetail+"getState() 获取非空"
    }
    func case3001():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esrespb:EndSessionResponse=EndSessionResponse(this.esreqb.build(),"")
        var exp01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"state":""#
        var exp02=#"","additionalParameters":{}}}"#
        commonResultContains(esrespb.jsonSerialize().toString(),exp01,true)
        commonResultContains(esrespb.jsonSerialize().toString(),exp02,true)
        this.testDetail=this.testDetail+"jsonSerialize(): 获取准确State为空"
    }
    func case3002():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esrespb:EndSessionResponse=EndSessionResponse(this.esreqb.build(),"State 002")
        var exp01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"state":""#
        var exp02=#"","additionalParameters":{}},"state":"State 002"}"#
        commonResultContains(esrespb.jsonSerialize().toString(),exp01,true)
        commonResultContains(esrespb.jsonSerialize().toString(),exp02,true)
        this.testDetail=this.testDetail+"jsonSerialize(): 获取准确State非空"
    }
    func case4001():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esrespb:EndSessionResponse=EndSessionResponse(this.esreqb.build(),"State 003")
        var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(esrespb.jsonSerialize())
        commonResult(esrespb.jsonSerialize().toString(),esrespbNew.jsonSerialize().toString())
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 正确json"
    }
    func case4002():Unit{
        var jsondata=JsonObject()
        try{
            var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(jsondata)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: authorization request not provided and not found in JSON"
            commonResultException(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 入参json不含key:request和state"
    }
    func case4003():Unit{
        var jsondata=JsonObject(HashMap<String,JsonValue>([("state",JsonString("State 004"))]))
        try{
            var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(jsondata)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: authorization request not provided and not found in JSON"
            commonResultException(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 入参json不含key:request"
    }
    func case4004():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var jsondata=JsonObject(HashMap<String,JsonValue>([("request",this.esreqb.build().jsonSerialize())]))
        var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(jsondata)
        var exp01=#""#
        commonResultContains(esrespbNew.getState(),exp01,true)
        commonResultContains(esrespbNew.jsonSerialize().toString(),exp01,true)
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 入参json含key:request不含state"
    }
    func case4005():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var jsondata=JsonObject(HashMap<String,JsonValue>([("request",this.esreqb.build().jsonSerialize()),("state",JsonString("State 005"))]))
        var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(jsondata)
        var exp01=#""#
        commonResultContains(esrespbNew.getState(),exp01,true)
        commonResultContains(esrespbNew.jsonSerialize().toString(),exp01,true)
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 入参json含key:request,含state"
    }
    func case5001():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esrespb:EndSessionResponse=EndSessionResponse(this.esreqb.build(),"State 5003")
        var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(esrespb.jsonSerialize().toString())
        commonResult(esrespb.jsonSerialize().toString(),esrespbNew.jsonSerialize().toString())
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 正确json"
    }
    func case5002():Unit{
        var jsondata=JsonObject()
        try{
            var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(jsondata.toString())
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: authorization request not provided and not found in JSON"
            commonResultException(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 入参json不含key:request和state"
    }
    func case5003():Unit{
        var jsondata=JsonObject(HashMap<String,JsonValue>([("state",JsonString("State 5004"))]))
        try{
            var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(jsondata.toString())
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: authorization request not provided and not found in JSON"
            commonResultException(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 入参json不含key:request"
    }
    func case5004():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var jsondata=JsonObject(HashMap<String,JsonValue>([("request",this.esreqb.build().jsonSerialize())]))
        var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(jsondata.toString())
        var exp01=#""#
        commonResultContains(esrespbNew.getState(),exp01,true)
        commonResultContains(esrespbNew.jsonSerialize().toString(),exp01,true)
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 入参json含key:request不含state"
    }
    func case5005():Unit{
        this.esreqb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var jsondata=JsonObject(HashMap<String,JsonValue>([("request",this.esreqb.build().jsonSerialize()),("state",JsonString("State 5005"))]))
        var esrespbNew:EndSessionResponse=EndSessionResponse.jsonDeserialize(jsondata.toString())
        var exp01=#""#
        commonResultContains(esrespbNew.getState(),exp01,true)
        commonResultContains(esrespbNew.jsonSerialize().toString(),exp01,true)
        this.testDetail=this.testDetail+"EndSessionResponse.jsonDeserialize 入参json含key:request,含state"
    }
    func case5006(): Unit{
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
            EndSessionResponse.jsonDeserialize("")
            commonResultException(false)
        } catch (e: NoneValueException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResultException(true)
        }
    }

    func exceptionStringTest(s: String, isRight: Bool): Unit{
        try {
            EndSessionResponse.jsonDeserialize(s)
            commonResultException(isRight)
        } catch (e: JsonException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResultException(!isRight)
        }
    }
    func commonResultException(flag:Bool,e!:Option<Exception>=Option<Exception>.None){
        if(let Some(v)<-e){
            if(!flag){
                this.failMsg=this.failMsg+v.toString()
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
