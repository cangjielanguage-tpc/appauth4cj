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

@Entry
@Component
class TestAuthorizationRequestBuilder02 {
    @State
    var title: String = "AuthorizationRequestBuilder 02"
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
                ("case12 001",this.case12001),("case12 002",this.case12002),("case12 003",this.case12003),
                ("case13 001",this.case13001),("case13 002",this.case13002),
                ("case14 001",this.case14001),("case14 002",this.case14002),
                ("case15 001",this.case15001),("case15 002",this.case15002),

                ("case16 001",this.case16001),("case16 002",this.case16002),("case16 003",this.case16003),("case16 004",this.case16004),("case16 005",this.case16005),("case16 006",this.case16006),
                ("case17 001",this.case17001),("case17 002",this.case17002),("case17 003",this.case17003),("case17 004",this.case17004),
                ("case18 001",this.case18001),("case18 002",this.case18002),
                ("case19 001",this.case19001),("case19 002",this.case19002)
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

    func case12001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setScope("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: scope cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setScope 为空"
    }
    func case12002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setScope("ABC EFG")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setScope 为非法"
    }
    func case12003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setScope("ABC + EFG+ wxh")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setScope 为合法"
    }
    func case13001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var scopes:Array<String>=["a","b","c","d e"]
        arb.setScopes(scopes)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setScopes 为非空数组"
    }
    func case13002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var scopes:Array<String>=[]
        try{
            arb.setScopes(scopes)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: scopes cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
//        arb.setScopes(scopes)
//        commonResult(true)
//        arb.build()
        this.testDetail=this.testDetail+"setScopes 为空数组"
    }
    func case14001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setState("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: state cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setState: 入参为空"
    }
    func case14002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setState("State 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setState: 入参非空"
    }
    func case15001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setNonce("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: nonce cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setNonce: 入参为空"
    }
    func case15002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setNonce("Nonce 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setNonce: 入参非空"
    }
    func case16001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier=""
        try{
            arb.setCodeVerifier(codeVerifier)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier length is shorter than allowed by the PKCE specification"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: 入参为空,异常,当前长度${codeVerifier.size}"
    }
    func case16002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setCodeVerifier: CodeVerifier长度大于等于43,当前长度${codeVerifier.size}"
    }
    func case16003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+
        "0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"01234567"//128
        arb.setCodeVerifier(codeVerifier)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setCodeVerifier: CodeVerifier长度大于等于128,当前长度${codeVerifier.size}"
    }
    func case16004():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+
        "0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"012345678"//130
        try{
            arb.setCodeVerifier(codeVerifier)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier length is longer than allowed by the PKCE specification"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: CodeVerifier长度大于等于128,当前长度${codeVerifier.size}"
    }
    func case16005():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="abcdefghijklmnopqrstuv+++%$#wxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        try{
            arb.setCodeVerifier(codeVerifier)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier string contains illegal characters"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: 包含不合法的字符，合法正则：\"^[0-9a-zA-Z\\-\\.\\_\\~]{43,128}$\",当前长度${codeVerifier.size}"
    }
    func case16006():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQ0123456789"
        arb.setCodeVerifier(codeVerifier)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setCodeVerifier: 合法格式,当前长度${codeVerifier.size}"
    }
    func case17001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier:String="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        var codeVerifierChallenge:String=""
        var codeVerifierChallengeMethod:String=""
        try{
            arb.setCodeVerifier(codeVerifier,codeVerifierChallenge,codeVerifierChallengeMethod)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: code verifier challenge cannot be empty if verifier is set"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: verifier被设置,但code verifier challenge 为空"
    }
    func case17002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier:String="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        var codeVerifierChallenge:String="adv"
        var codeVerifierChallengeMethod:String=""
        try{
            arb.setCodeVerifier(codeVerifier,codeVerifierChallenge,codeVerifierChallengeMethod)
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: code verifier challenge method cannot be empty if verifier is set"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: verifier被设置,但 code verifier challenge method 为空"
    }
    func case17003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier:String=""
        var codeVerifierChallenge:String="adv"
        var codeVerifierChallengeMethod:String=""
        try{
            arb.setCodeVerifier(codeVerifier,codeVerifierChallenge,codeVerifierChallengeMethod)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier length is shorter than allowed by the PKCE specification"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: codeVerifier为空,codeverifierchallenge"
    }
    func case17004():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var codeVerifier:String=""
        var codeVerifierChallenge:String=""
        var codeVerifierChallengeMethod:String="codeVerifierChallengeMethod"
        try{
            arb.setCodeVerifier(codeVerifier,codeVerifierChallenge,codeVerifierChallengeMethod)
            commonResult(false)
        }catch(e:IllegalArgumentException){
            this.failExpDetail="IllegalArgumentException: codeVerifier length is shorter than allowed by the PKCE specification"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setCodeVerifier: codeVerifier为空,code verifier challenge method不为空"
    }

    func case18001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        try{
            arb.setResponseMode("")
            commonResult(false)
        }catch(e:NoneValueException){
            this.failExpDetail="NoneValueException: responseMode cannot be empty"
            commonResult(this.failExpDetail==e.toString(),e:Option<Exception>.Some(e))
        }
        this.testDetail=this.testDetail+"setResponseMode: 入参为空"
    }
    func case18002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setResponseMode("ResponseMode 001")
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setResponseMode: 入参非空"
    }

    func case19001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setClaims: 入参非空jsonObject"
    }
    func case19002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var claims:JsonObject=JsonObject()
        arb.setClaims(claims)
        commonResult(true)
        arb.build()
        this.testDetail=this.testDetail+"setClaims: 入参空jsonObject"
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