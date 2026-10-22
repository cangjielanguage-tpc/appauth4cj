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

@Entry
@Component
class TestEndSessionRequest01 {
    @State
    var title: String = "EndSessionRequest 01"
    @State  var result: String = "测试结果: "
    @State  var caseName: String = "Init"
    @State  var testDetail: String = "测试内容： "
    @State  var failMsg: String = "实际异常: "
    @State  var failMsgExp: String = "预期异常信息: "
    @State  var failExpDetail: String = ""
    @State  var actDetail: String ="真实结果："
    @State  var configuration:AuthorizationServiceConfiguration=getAuthorizationServiceConfiguration()
    @State  var cases:Array<(String,()->Unit)>=[]
    @State  var esrb:EndSessionRequest_Builder=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())

    protected func aboutToAppear() {
        this.cases=[
                ("case1 001",this.case1001),("case1 002",this.case1002),("case1 003",this.case1003),
                ("case2 001",this.case2001),("case2 002",this.case2002),("case2 003",this.case2003),
                ("case3 001",this.case3001),("case3 002",this.case3002),("case3 003",this.case3003),("case3 004",this.case3004),
                ("case4 001",this.case4001),("case4 002",this.case4002),
                ("case5 001",this.case5001),("case5 002",this.case5002),
                ("case6 001",this.case6001),("case6 002",this.case6002),
                ("case7 001",this.case7001),("case7 002",this.case7002),("case7 003",this.case7003)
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
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esrb:EndSessionRequest=this.esrb.build()
        commonResult(esrb.getState().isEmpty(),false)
        this.testDetail=this.testDetail+"getState 不设置,返回随机值"
    }
    func case1002():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        this.esrb.setState("Cur State")
        var esrb:EndSessionRequest=this.esrb.build()
        commonResult(esrb.getState(),"Cur State")
        this.testDetail=this.testDetail+"getState 设置：Cur State"
    }
    func case1003():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        try{
            esrb.setState("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: state cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }

//        this.esrb.setState("")
//        var esrb:EndSessionRequest=this.esrb.build()
//        commonResult(esrb.getState(),"")
        this.testDetail=this.testDetail+"getState 设置为空"
    }
    func case2001():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esrb:EndSessionRequest=this.esrb.build()
        commonResult(esrb.getUiLocales().toArray().toString(),"[]")
        this.testDetail=this.testDetail+"getUiLocales 不设置获取准确"
    }
    func case2002():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var uiLocalesValues:Array<String>=["scope01","scope02","scope03","scope04","scope05","scope01"]
        this.esrb.setUiLocalesValues(uiLocalesValues)
        var esrb:EndSessionRequest=this.esrb.build()
        commonResult(esrb.getUiLocales().toArray().toString(),"[scope01, scope02, scope03, scope04, scope05]")
        this.testDetail=this.testDetail+"getUiLocales 设置存在重复"
    }
    func case2003():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var uiLocale:String="scope01 scope02 scope03 scope04 scope05 scope01"
        this.esrb.setUiLocales(uiLocale)
        var esrb:EndSessionRequest=this.esrb.build()
        commonResult(esrb.getUiLocales().toArray().toString(),"[scope01, scope02, scope03, scope04, scope05]")
        this.testDetail=this.testDetail+"getUiLocales 设置setUiLocales入参存在空格"
    }
    func case3001():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
        var esrb:EndSessionRequest=this.esrb.build()
        var exp01="?state="//state未设置是随机值，这里只判断，随机值存在即可
        commonResultContains(esrb.toUri().toString(),exp01,true)
        this.testDetail=this.testDetail+"toUri 不设置获取准确"
    }
    func case3002():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
        this.esrb.setPostLogoutRedirectUri(postLogoutRedirectUri)
        var esrb:EndSessionRequest=this.esrb.build()
        var exp01="?state="//state未设置是随机值，这里只判断，随机值存在即可
        var exp02="&post_logout_redirect_uri=http%3A%2F%2Ftest.openid.com%2Fo%2Foauth%2FpostLogoutRedirectUri"//参数1
        commonResultContains(esrb.toUri().toString(),exp01,true)
        commonResultContains(esrb.toUri().toString(),exp02,true)
        this.testDetail=this.testDetail+"toUri 设置postLogoutRedirectUri"
    }
    func case3003():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        this.esrb.setAdditionalParameters(map)
        var esrb:EndSessionRequest=this.esrb.build()
        var exp01="?state="//state未设置是随机值，这里只判断，随机值存在即可
        var exp02="&key01=value01"//参数1
        var exp03="&key02=value02"//参数2
        commonResultContains(esrb.toUri().toString(),exp01,true)
        commonResultContains(esrb.toUri().toString(),exp02,true)
        commonResultContains(esrb.toUri().toString(),exp03,true)
        this.testDetail=this.testDetail+"toUri 设置additionalParameters非空"
    }
    func case3004():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
        var map:HashMap<String, String>=HashMap<String, String>()
        this.esrb.setAdditionalParameters(map)
        var esrb:EndSessionRequest=this.esrb.build()
        var exp01="?state="//state未设置是随机值，这里只判断，随机值存在即可
        var exp02="&key01=value01"//参数1
        var exp03="&key02=value02"//参数2
        commonResultContains(esrb.toUri().toString(),exp01,true)
        commonResultContains(esrb.toUri().toString(),exp02,false)
        commonResultContains(esrb.toUri().toString(),exp03,false)
        this.testDetail=this.testDetail+"toUri 设置additionalParameters空"
    }
    func case4001():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esrb:EndSessionRequest=this.esrb.build()
        var exp01="?state="//state未设置是随机值，这里只判断，随机值存在即可
        var exp02="&key01=value01"//参数1
        var exp03="&key02=value02"//参数2
        commonResultContains(esrb.jsonSerialize().toString(),exp01,true)
        commonResultContains(esrb.jsonSerialize().toString(),exp02,false)
        commonResultContains(esrb.jsonSerialize().toString(),exp03,false)
        this.testDetail=this.testDetail+"esrb.jsonSerialize() 默认值"
    }
    func case4002():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        //var asc:AuthorizationServiceConfiguration=AuthorizationServiceConfiguration(getAuthorizationServiceDiscovery())
        //this.esrb.setAuthorizationServiceConfiguration(asc)
        this.esrb.setIdTokenHint("new IdTokenHint")
        this.esrb.setPostLogoutRedirectUri(postLogoutRedirectUri)
        this.esrb.setState("new State")
        this.esrb.setUiLocales("new UiLocales")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        this.esrb.setAdditionalParameters(map)
        var esr:EndSessionRequest=this.esrb.build()
        var exp=##"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"id_token_hint":"new IdTokenHint","post_logout_redirect_uri":"http://test.openid.com/o/oauth/postLogoutRedirectUri","state":"new State","ui_locales":"new UiLocales","additionalParameters":{"key01":"value01","key02":"value02"}}"##
        commonResult(esr.jsonSerialize().toString(),exp)
        this.testDetail=this.testDetail+"esrb.jsonSerialize() 非默认值"
    }
    func case5001():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esr:EndSessionRequest=this.esrb.build()
        var exp01=##"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"##
        var exp02=##""state":""##
        var exp03=##","additionalParameters":{}}"##
        commonResultContains(esr.jsonSerializeString(),exp01,true)
        commonResultContains(esr.jsonSerializeString(),exp02,true)
        commonResultContains(esr.jsonSerializeString(),exp03,true)
        this.testDetail=this.testDetail+"esrb.jsonSerializeString() 默认值"
    }
    func case5002():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var asc:AuthorizationServiceConfiguration=AuthorizationServiceConfiguration(getAuthorizationServiceDiscovery())
        //this.esrb.setAuthorizationServiceConfiguration(asc)
        this.esrb.setIdTokenHint("new IdTokenHint")
        this.esrb.setPostLogoutRedirectUri(postLogoutRedirectUri)
        this.esrb.setState("new State")
        this.esrb.setUiLocales("new UiLocales")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        this.esrb.setAdditionalParameters(map)
        var esr:EndSessionRequest=this.esrb.build()
        var exp=##"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"id_token_hint":"new IdTokenHint","post_logout_redirect_uri":"http://test.openid.com/o/oauth/postLogoutRedirectUri","state":"new State","ui_locales":"new UiLocales","additionalParameters":{"key01":"value01","key02":"value02"}}"##
        commonResult(esr.jsonSerializeString(),exp)
        this.testDetail=this.testDetail+"esrb.jsonSerializeString() 非默认值"
    }
    func case6001():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esr:EndSessionRequest=this.esrb.build()
        var esrNew=EndSessionRequest.jsonDeserialize(esr.jsonSerialize())
        var exp01=##"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"##
        var exp02=##""state":""##
        var exp03=##"","additionalParameters":{}}"##
        commonResultContains(esrNew.jsonSerializeString(),exp01,true)
        commonResultContains(esrNew.jsonSerializeString(),exp02,true)
        commonResultContains(esrNew.jsonSerializeString(),exp03,true)
        this.testDetail=this.testDetail+"esrb.jsonDeserialize(JSONObject json) 默认值"
    }
    func case6002():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var asc:AuthorizationServiceConfiguration=AuthorizationServiceConfiguration(getAuthorizationServiceDiscovery())
        //this.esrb.setAuthorizationServiceConfiguration(asc)
        this.esrb.setIdTokenHint("new IdTokenHint")
        this.esrb.setPostLogoutRedirectUri(postLogoutRedirectUri)
        this.esrb.setState("new State")
        this.esrb.setUiLocales("new UiLocales")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        this.esrb.setAdditionalParameters(map)
        var esr:EndSessionRequest=this.esrb.build()
        var esrNew:EndSessionRequest=EndSessionRequest.jsonDeserialize(esr.jsonSerialize())
        var exp=##"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"id_token_hint":"new IdTokenHint","post_logout_redirect_uri":"http://test.openid.com/o/oauth/postLogoutRedirectUri","state":"new State","ui_locales":"new UiLocales","additionalParameters":{"key01":"value01","key02":"value02"}}"##
        commonResult(esrNew.jsonSerializeString(),exp)
        this.testDetail=this.testDetail+"esrb.jsonDeserialize(JSONObject json) 非默认值"
    }
    func case7001():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var esr:EndSessionRequest=this.esrb.build()
        var esrNew=EndSessionRequest.jsonDeserialize(esr.jsonSerialize().toJsonString())
        var exp01=##"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"##
        var exp02=##""state":""##
        var exp03=##"","additionalParameters":{}}"##
        commonResultContains(esrNew.jsonSerializeString(),exp01,true)
        commonResultContains(esrNew.jsonSerializeString(),exp02,true)
        commonResultContains(esrNew.jsonSerializeString(),exp03,true)
        this.testDetail=this.testDetail+"esrb.jsonDeserialize(String jsonStr) 默认值"
    }
    func case7002():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfiguration())
        var asc:AuthorizationServiceConfiguration=AuthorizationServiceConfiguration(getAuthorizationServiceDiscovery())
        //this.esrb.setAuthorizationServiceConfiguration(asc)
        this.esrb.setIdTokenHint("new IdTokenHint")
        this.esrb.setPostLogoutRedirectUri(postLogoutRedirectUri)
        this.esrb.setState("new State")
        this.esrb.setUiLocales("new UiLocales")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        this.esrb.setAdditionalParameters(map)
        var esr:EndSessionRequest=this.esrb.build()
        var esrNew:EndSessionRequest=EndSessionRequest.jsonDeserialize(esr.jsonSerialize())
        var exp=##"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"id_token_hint":"new IdTokenHint","post_logout_redirect_uri":"http://test.openid.com/o/oauth/postLogoutRedirectUri","state":"new State","ui_locales":"new UiLocales","additionalParameters":{"key01":"value01","key02":"value02"}}"##
        commonResult(esrNew.jsonSerializeString(),exp)
        this.testDetail=this.testDetail+"esrb.jsonDeserialize(String jsonStr) 非默认值"
    }

    func case7003(): Unit{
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
            EndSessionRequest.jsonDeserialize("")
            commonResult(false)
        } catch (e: NoneValueException) {
        	Hilog.error(123, "case", "特殊字符串测试触发：" + e.message)
            commonResult(true)
        }
    }

    func exceptionStringTest(s: String, isRight: Bool): Unit{
        try {
            EndSessionRequest.jsonDeserialize(s)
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
