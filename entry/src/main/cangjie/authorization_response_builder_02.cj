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
import appauth.EndSessionRequest_Builder
import std.collection.HashMap
import appauth.EndSessionRequest
import ohos.hilog.Hilog
import appauth.AuthorizationRequest_Builder
import appauth.AuthorizationResponse_Builder

@Entry
@Component
class TestAuthorizationResponseBuilder02 {
    @State
    var title: String = "AuthorizationResponseBuilder_02"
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
                ("case10 001",this.case10001),("case10 002",this.case10002),
                ("case11 001",this.case11001),("case11 002",this.case11002),
                ("case12 001",this.case12001),("case12 002",this.case12002),("case12 003",this.case12003),("case12 004",this.case12004),("case12 005",this.case12005),
                ("case12 006",this.case12006),("case12 007",this.case12007),("case12 008",this.case12008),("case12 009",this.case12009),("case12 010",this.case12010),
                ("case12 011",this.case12011),("case12 012",this.case12012),("case12 013",this.case12013),("case12 014",case12014)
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

    func case10001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setScope("")
        arrespb.build()
        commonResult(true)
        this.testDetail=this.testDetail+"setScope: 入参为空"
    }
    func case10002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setScope("Scope 001")
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setScope: 入参非空"
    }
    func case11001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var scopes:Array<String>=["scopes01","scopes02","scopes03"]
        arrespb.setScopes(scopes)
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setScopes: 非空数组"
    }
    func case11002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var scopes:Array<String>=[]
        arrespb.setScopes(scopes)
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setScopes: 空数组"
    }
    func case12001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arrespb.setAdditionalParameters(map).build()
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key不在原始参数"
    }
    func case12002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>()
        arrespb.setAdditionalParameters(map).build()
        commonResult(true)
        arrespb.build()
        this.testDetail=this.testDetail+"setAdditionalParameters 入参为空"
    }
    func case12003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("request","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter request is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数request"
    }
    func case12004():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("additional_parameters","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter additional_parameters is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数additional_parameters"
    }
    func case12005():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("expires_at","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter expires_at is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数expires_at"
    }
    func case12006():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("state","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter state is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数state"
    }
    func case12007():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("token_type","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter token_type is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数token_type"
    }
    func case12008():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("code","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter code is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数code"
    }
    func case12009():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("access_token","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter access_token is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数access_token"
    }
    func case12010():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("expires_in","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter expires_in is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数expires_in"
    }
    func case12011():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("id_token","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter id_token is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数id_token"
    }
    func case12012():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("scope","value02")])
        try{
            arrespb.setAdditionalParameters(map).build()
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: Parameter scope is directly supported via the authorization request builder, use the builder method instead"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key是原始参数scope"
    }
    func case12013():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var map:HashMap<String, String>=HashMap<String, String>([("","value02"),("scope01",""),("","")])
        arrespb.setAdditionalParameters(map).build()
        commonResult(true)
        this.testDetail=this.testDetail+"setAdditionalParameters 入参非空 key,value中存在空字符串"
    }

    func case12014():Unit{
        var params = [
            ".-*_+",
            "!\"",
            "%21%222",
            "中e12"
            ]
        for (p in params) {
            var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
            var arreq=arb.build()
            var arrespb=AuthorizationResponse_Builder(arreq)
            arrespb.setState(p)
            arrespb.setTokenType(p)
            arrespb.setAuthorizationCode(p)
            arrespb.setAccessToken(p)
            arrespb.setIdToken(p)
            arrespb.setScope(p)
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