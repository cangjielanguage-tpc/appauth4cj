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
import appauth.EndSessionResponse_Builder
import appauth.EndSessionResponse

@Entry
@Component
class TestEndSessionResponseBuilder01 {
    @State
    var title: String = "EndSessionResponseBuilder 01"
    @State  var result: String = "测试结果: "
    @State  var caseName: String = "Init"
    @State  var testDetail: String = "测试内容： "
    @State  var failMsg: String = "实际异常: "
    @State  var failMsgExp: String = "预期异常信息: "
    @State  var failExpDetail: String = ""
    @State  var actDetail: String ="真实结果："
    @State  var configuration:AuthorizationServiceConfiguration=getAuthorizationServiceConfiguration()
    @State  var cases:Array<(String,()->Unit)>=[]
    @State  var esrb:EndSessionResponse_Builder=EndSessionResponse_Builder(getEndSessionRequest_Builder(getAuthorizationServiceConfiguration()).build())

    protected func aboutToAppear() {
        this.cases=[
                ("case1 001",this.case1001),
                ("case2 001",this.case2001),
                ("case3 001",this.case3001),("case3 002",this.case3002),("case3 003",this.case3003)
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
        this.esrb=EndSessionResponse_Builder(getEndSessionRequest_Builder(getAuthorizationServiceConfiguration()).build())
        var esr:EndSessionResponse=this.esrb.build()
        commonResult(esr.getState(),"")
        this.testDetail=this.testDetail+"构造器： 构造成功即可"
    }
    func case2001():Unit{
        this.esrb=EndSessionResponse_Builder(getEndSessionRequest_Builder(getAuthorizationServiceConfiguration()).build())
        //this.esrb.setRequest(getEndSessionRequest_Builder(getAuthorizationServiceConfiguration()).build())
        var esr:EndSessionResponse=this.esrb.build()
        commonResult(esr.getState(),"")
        this.testDetail=this.testDetail+"setRequest: 设置成功即可"
    }
    func case3001():Unit{
        this.esrb=EndSessionResponse_Builder(getEndSessionRequest_Builder(getAuthorizationServiceConfiguration()).build())
        try{
            this.esrb.setState("")
            commonResultException(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: state cannot be empty"
            commonResultException(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setState: 入参为空"
    }
    func case3002():Unit{
        this.esrb=EndSessionResponse_Builder(getEndSessionRequest_Builder(getAuthorizationServiceConfiguration()).build())
        this.esrb.setState("State")
        var esr=this.esrb.build()
        commonResult(esr.getState(),"State")
        this.testDetail=this.testDetail+"setState: 入参非空"
    }
    func case3003():Unit{
        var params = [
            ".-*_+",
            "!\"",
            "%21%222",
            "中e12"
            ]
        for (p in params) {
            var arb=EndSessionResponse_Builder(getEndSessionRequest_Builder(getAuthorizationServiceConfiguration()).build())
            arb.setState(p)
        }
        commonResultException(true)
    }
    func commonResultException(flag:Bool,e!:Option<Exception>=Option<Exception>.None){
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
    func initParam(){
        this.caseName = "当前用例："
        this.failMsg="异常信息："
        this.failMsgExp="预期异常信息："
        this.result="测试结果：未更新"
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
