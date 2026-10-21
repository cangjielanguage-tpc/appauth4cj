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
import appauth.AuthorizationRequest
import appauth.AuthorizationResponse_Builder
import appauth.AuthorizationResponse

@Entry
@Component
class Stander01 {
    @State
    var title: String = "Stander 01"
    @State  var result: String = "测试结果: "
    @State  var caseName: String = "Init"
    @State  var testDetail: String = "测试内容： "
    @State  var failMsg: String = "实际异常: "
    @State  var failMsgExp: String = "预期异常信息: "
    @State  var failExpDetail: String = ""
    @State  var actDetail: String ="真实结果："
    @State  var configuration:AuthorizationServiceConfiguration=getAuthorizationServiceConfigurationWithEnd()
    @State  var cases:Array<(String,()->Unit)>=[]
    @State  var esrb:EndSessionRequest_Builder=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())

    protected func aboutToAppear() {
        this.cases=[
                ("case1 001",this.case1001),("case1 002",this.case1002),("case1 003",this.case1003),
                ("case1 004",this.case1004),
                ("case1 005",this.case1005),("case1 006",this.case1006),("case1 007",this.case1007),
                ("case1 008",this.case1008),
                ("case2 001",this.case2001),("case2 002",this.case2002),("case2 003",this.case2003),
                ("case2 004",this.case2004),
                ("case2 005",this.case2005),("case2 006",this.case2006),("case2 007",this.case2007),
                ("case2 008",this.case2008),
                ("case3 001",this.case3001),("case3 002",this.case3002),("case3 003",this.case3003),
                ("case3 004",this.case3004),
                ("case3 005",this.case3005),("case3 006",this.case3006),("case3 007",this.case3007),
                ("case3 008",this.case3008)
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
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
        var esrb:EndSessionRequest=this.esrb.build()
        var exp01="?state="//state未设置是随机值，这里只判断，随机值存在即可
        commonResultContains(esrb.toUri().toString(),exp01,true)
        this.testDetail=this.testDetail+"toUri 不设置获取准确"
    }
    func case1002():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
        this.esrb.setPostLogoutRedirectUri(postLogoutRedirectUri)
        var esrb:EndSessionRequest=this.esrb.build()
        var exp01="?state="//state未设置是随机值，这里只判断，随机值存在即可
        var exp02="&post_logout_redirect_uri=http%3A%2F%2Ftest.openid.com%2Fo%2Foauth%2FpostLogoutRedirectUri"//参数1
        commonResultContains(esrb.toUri().toString(),exp01,true)
        commonResultContains(esrb.toUri().toString(),exp02,true)
        this.testDetail=this.testDetail+"toUri 设置postLogoutRedirectUri"
    }
    func case1003():Unit{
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
    func case1004():Unit{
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
    func case1005():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
        var esrb:EndSessionRequest=this.esrb.build()
        var exp01="?state="//state未设置是随机值，这里只判断，随机值存在即可
        var exp02="&key01=value01"//参数1
        var exp03="&key02=value02"//参数2
        commonResultContains(esrb.jsonSerialize().toString(),exp01,true)
        commonResultContains(esrb.jsonSerialize().toString(),exp02,false)
        commonResultContains(esrb.jsonSerialize().toString(),exp03,false)
        this.testDetail=this.testDetail+"esrb.jsonSerialize() 默认值"
    }
    func case1006():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
        var esr:EndSessionRequest=this.esrb.build()
        var exp01=##"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"##
        var exp02=##""state":""##
        var exp03=##","additionalParameters":{}}"##
        commonResultContains(esr.jsonSerializeString(),exp01,true)
        commonResultContains(esr.jsonSerializeString(),exp02,true)
        commonResultContains(esr.jsonSerializeString(),exp03,true)
        this.testDetail=this.testDetail+"esrb.jsonSerializeString() 默认值"
    }
    func case1007():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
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
    func case1008():Unit{
        this.esrb=getEndSessionRequest_Builder(getAuthorizationServiceConfigurationWithEnd())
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

    func case2001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
//        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"expires_at":-1,"additional_parameters":{}}"#
        commonResultContains(arresp.jsonSerializeString(),expStr01,true)
        commonResultContains(arresp.jsonSerializeString(),expStr02,true)
        commonResultContains(arresp.jsonSerializeString(),expStr03,true)
        commonResultContains(arresp.jsonSerializeString(),expStr04,true)
        commonResultContains(arresp.jsonSerializeString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerializeString: 不设置参数 "
    }
    func case2002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setState("State 001")
        arrespb.setTokenType("TokenType 001")
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        arrespb.setAccessToken("AccessToken 001")
        arrespb.setAccessTokenExpiresIn(10)
        arrespb.setAccessTokenExpirationTime(10)
        arrespb.setIdToken("IdToken 001")
        arrespb.setScope("Scope 001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arrespb.setAdditionalParameters(map).build()
        var arresp=arrespb.build()
//        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"state":"State 001","token_type":"TokenType 001","code":"AuthorizationCode 001","access_token":"AccessToken 001","expires_at":10,"id_token":"IdToken 001","scope":"Scope 001","additional_parameters":{"key01":"value01","key02":"value02"}}"#
        commonResultContains(arresp.jsonSerializeString(),expStr01,true)
        commonResultContains(arresp.jsonSerializeString(),expStr02,true)
        commonResultContains(arresp.jsonSerializeString(),expStr03,true)
        commonResultContains(arresp.jsonSerializeString(),expStr04,true)
        commonResultContains(arresp.jsonSerializeString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerializeString: 设置全部参数 "
    }
    func case2003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()

//        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"expires_at":-1,"additional_parameters":{}}"#

        commonResultContains(arresp.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerialize: 不设置参数 "
    }
    func case2004():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setState("State 001")
        arrespb.setTokenType("TokenType 001")
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        arrespb.setAccessToken("AccessToken 001")
        arrespb.setAccessTokenExpiresIn(10)
        arrespb.setAccessTokenExpirationTime(10)
        arrespb.setIdToken("IdToken 001")
        arrespb.setScope("Scope 001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arrespb.setAdditionalParameters(map).build()
        var arresp=arrespb.build()

//        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"state":"State 001","token_type":"TokenType 001","code":"AuthorizationCode 001","access_token":"AccessToken 001","expires_at":10,"id_token":"IdToken 001","scope":"Scope 001","additional_parameters":{"key01":"value01","key02":"value02"}}"#

        commonResultContains(arresp.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arresp.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerialize: 设置全部参数 "
    }
    func case2005():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        var arrespNew=AuthorizationResponse.jsonDeserialize(arresp.jsonSerialize())
//        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"expires_at":-1,"additional_parameters":{}}"#

        commonResultContains(arrespNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonDeserialize-jsonObject: 不设置参数 "
    }
    func case2006():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setState("State 001")
        arrespb.setTokenType("TokenType 001")
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        arrespb.setAccessToken("AccessToken 001")
        arrespb.setAccessTokenExpiresIn(10)
        arrespb.setAccessTokenExpirationTime(10)
        arrespb.setIdToken("IdToken 001")
        arrespb.setScope("Scope 001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arrespb.setAdditionalParameters(map).build()
        var arresp=arrespb.build()
        var arrespNew=AuthorizationResponse.jsonDeserialize(arresp.jsonSerialize())
//        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"state":"State 001","token_type":"TokenType 001","code":"AuthorizationCode 001","access_token":"AccessToken 001","expires_at":10,"id_token":"IdToken 001","scope":"Scope 001","additional_parameters":{"key01":"value01","key02":"value02"}}"#

        commonResultContains(arrespNew.jsonSerializeString(),expStr01,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr02,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr03,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr04,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonDeserialize-jsonObject: 设置全部参数 "
    }
    func case2007():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        var arresp=arrespb.build()
        var arrespNew=AuthorizationResponse.jsonDeserialize(arresp.jsonSerializeString())

//        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"expires_at":-1,"additional_parameters":{}}"#

        commonResultContains(arrespNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arrespNew.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonDeserialize-string: 不设置参数 "
    }
    func case2008():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var arreq=arb.build()
        var arrespb=AuthorizationResponse_Builder(arreq)
        arrespb.setState("State 001")
        arrespb.setTokenType("TokenType 001")
        arrespb.setAuthorizationCode("AuthorizationCode 001")
        arrespb.setAccessToken("AccessToken 001")
        arrespb.setAccessTokenExpiresIn(10)
        arrespb.setAccessTokenExpirationTime(10)
        arrespb.setIdToken("IdToken 001")
        arrespb.setScope("Scope 001")
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arrespb.setAdditionalParameters(map).build()
        var arresp=arrespb.build()
        var arrespNew=AuthorizationResponse.jsonDeserialize(arresp.jsonSerializeString())
//        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr01=#"{"request":{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#"","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}},"state":"State 001","token_type":"TokenType 001","code":"AuthorizationCode 001","access_token":"AccessToken 001","expires_at":10,"id_token":"IdToken 001","scope":"Scope 001","additional_parameters":{"key01":"value01","key02":"value02"}}"#

        commonResultContains(arrespNew.jsonSerializeString(),expStr01,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr02,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr03,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr04,true)
        commonResultContains(arrespNew.jsonSerializeString(),expStr05,true)

        this.testDetail=this.testDetail+"jsonDeserialize-string: 设置全部参数 "
    }

    func case3001():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var ar=arb.build()
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr03,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr04,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerialize: 参数设置为空"
    }
    func case3002():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setClientId("clientId 001")
        arb.setDisplay("display 001")
        arb.setLoginHint("LoginHint 001")
        arb.setPrompt("Prompt 001")
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        arb.setPromptValues(promptValues)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        arb.setUiLocales("UiLocales")
        arb.setResponseType("ResponseType 001")
        arb.setRedirectUri(registrationEndpoint)
        arb.setScope("ABC EFG")
        arb.setState("State 001")
        arb.setNonce("Nonce 001")
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        arb.setResponseMode("ResponseMode 001")
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arb.setAdditionalParameters(map)
        var ar=arb.build()
//        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
//        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"eight five four nine seven six three two","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"two three four five six seven eight nine","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        this.testDetail=this.testDetail+"jsonSerialize: 参数全部设置"
    }
    func case3003():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var ar=arb.build()
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr03,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr04,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerializeString: 参数设置为空"
    }
    func case3004():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setClientId("clientId 001")
        arb.setDisplay("display 001")
        arb.setLoginHint("LoginHint 001")
        arb.setPrompt("Prompt 001")
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        arb.setPromptValues(promptValues)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        arb.setUiLocales("UiLocales")
        arb.setResponseType("ResponseType 001")
        arb.setRedirectUri(registrationEndpoint)
        arb.setScope("ABC EFG")
        arb.setState("State 001")
        arb.setNonce("Nonce 001")
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        arb.setResponseMode("ResponseMode 001")
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arb.setAdditionalParameters(map)
        var ar=arb.build()
//        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
//        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"eight five four nine seven six three two","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"two three four five six seven eight nine","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        this.testDetail=this.testDetail+"jsonSerializeString: 参数全部设置"
    }
    func case3005():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var ar=arb.build()
        var arNew=AuthorizationRequest.jsonDeserialize(ar.jsonSerialize())
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}}"#
        commonResultContains(ar.jsonSerialize().toString(),expStr01,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr02,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr03,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr04,true)
        commonResultContains(ar.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonDeserialize-jsonobject: 参数设置为空"
    }
    func case3006():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setClientId("clientId 001")
        arb.setDisplay("display 001")
        arb.setLoginHint("LoginHint 001")
        arb.setPrompt("Prompt 001")
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        arb.setPromptValues(promptValues)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        arb.setUiLocales("UiLocales")
        arb.setResponseType("ResponseType 001")
        arb.setRedirectUri(registrationEndpoint)
        arb.setScope("ABC EFG")
        arb.setState("State 001")
        arb.setNonce("Nonce 001")
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        arb.setResponseMode("ResponseMode 001")
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arb.setAdditionalParameters(map)
        var ar=arb.build()
        var arNew=AuthorizationRequest.jsonDeserialize(ar.jsonSerialize())
//        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
//        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"eight five four nine seven six three two","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"two three four five six seven eight nine","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResultContains(arNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr02,true)
        this.testDetail=this.testDetail+"jsonDeserialize-jsonobject: 参数全部设置"
    }
    func case3007():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        var ar=arb.build()
        var arNew=AuthorizationRequest.jsonDeserialize(ar.jsonSerializeString())
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token"},"clientId":"clientId","responseType":"responseType","redirectUri":"https://testidp.example.com/authorizationEndpoint","state":""#
        var expStr02=#","nonce":""#
        var expStr03=#"","codeVerifier":""#
        var expStr04=#"","codeVerifierChallenge":""#
        var expStr05=#"","codeVerifierChallengeMethod":"S256","claims":{},"additionalParameters":{}}"#
        commonResultContains(arNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr02,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr03,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr04,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr05,true)
        this.testDetail=this.testDetail+"jsonSerialize-String: 参数设置为空"
    }
    func case3008():Unit{
        var arb=AuthorizationRequest_Builder(this.configuration,"clientId","responseType",authorizationEndpoint)
        arb.setClientId("clientId 001")
        arb.setDisplay("display 001")
        arb.setLoginHint("LoginHint 001")
        arb.setPrompt("Prompt 001")
        var promptValues:Array<String>=["promptValues01","promptValues02","promptValues03"]
        arb.setPromptValues(promptValues)
        var uiLocalesValues:Array<String>=["uiLocalesValues01","uiLocalesValues02","uiLocalesValues03"]
        arb.setUiLocalesValues(uiLocalesValues)
        arb.setUiLocales("UiLocales")
        arb.setResponseType("ResponseType 001")
        arb.setRedirectUri(registrationEndpoint)
        arb.setScope("ABC EFG")
        arb.setState("State 001")
        arb.setNonce("Nonce 001")
        var codeVerifier="0123456789"+"0123456789"+"0123456789"+"0123456789"+"012"
        arb.setCodeVerifier(codeVerifier)
        arb.setResponseMode("ResponseMode 001")
        var claims:JsonObject=JsonObject(HashMap<String,JsonValue>([("param01",JsonInt(1)),("param02",JsonInt(1))]))
        arb.setClaims(claims)
        var claimsLocalesValues:Array<String>=["two","three","four","five","six","seven","eight","nine"]
        arb.setClaimsLocales(claimsLocalesValues)
        var map:HashMap<String, String>=HashMap<String, String>([("key01","value01"),("key02","value02")])
        arb.setAdditionalParameters(map)
        var ar=arb.build()
        var arNew=AuthorizationRequest.jsonDeserialize(ar.jsonSerializeString())
        var expStr01=#"{"configuration":{"authorizationEndpoint":"https://testidp.example.com/authorize","tokenEndpoint":"https://testidp.example.com/token","registrationEndpoint":"https://testidp.example.com/regist","endSessionEndpoint":"https://testidp.example.com/end"},"clientId":"clientId 001","responseType":"ResponseType 001","redirectUri":"https://testidp.example.com/registrationEndpoint","display":"display 001","login_hint":"LoginHint 001","scope":"ABC EFG","prompt":"promptValues01 promptValues02 promptValues03","ui_locales":"UiLocales","state":"State 001","nonce":"Nonce 001","codeVerifier":"0123456789012345678901234567890123456789012","codeVerifierChallenge":""#
        var expStr02=#","codeVerifierChallengeMethod":"S256","responseMode":"ResponseMode 001","claims":{"param01":1,"param02":1},"claimsLocales":"two three four five six seven eight nine","additionalParameters":{"key01":"value01","key02":"value02"}}"#
        commonResultContains(arNew.jsonSerialize().toString(),expStr01,true)
        commonResultContains(arNew.jsonSerialize().toString(),expStr02,true)
        this.testDetail=this.testDetail+"jsonSerialize-String: 参数全部设置"
    }

    func commonResultContains(actString:String,expString:String,expFlag:Bool): Unit{
        Hilog.error(222, "commonResult", "actString-----> ${actString}")
        Hilog.error(222, "commonResult", "expString-----> ${expString}")
        this.result="测试结果：${actString.contains(expString)==expFlag}"
        if(actString.contains(expString)!=expFlag && expFlag==false){
            this.actDetail="真实值：${actString}"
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
