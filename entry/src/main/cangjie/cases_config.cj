package ohos_app_cangjie_entry

var casesCommon:Array<Array<String>>=[
       // ["CircleImageModelPage","CircleImageModel 测试"],//跳转页面:测试类型
        ["CircleImageModelPageStable","稳定性测试"]//跳转页面:测试类型
    ]
public func getRunCases():Array<Array<String>>{
    return casesCommon
}
public class RefreshTypeMapParam {
    var id: Int64 = 0
    var name: String = ""
    var url: String = ""

    public init(id: Int64, name: String, url: String) {
        this.id = id
        this.name = name
        this.url = url
    }
}