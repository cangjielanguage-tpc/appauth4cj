# appauth4cj库

## 介绍

appauth4cj专注于实现OAuth 2.0和OpenID Connect协议, 为移动应用、桌面应用及Web应用提供安全、标准化的身份认证与授权解决方案。
1. 协议实现与标准化支持
2. 安全增强与最佳实践
3. 令牌管理与生命周期控制
4. 跨平台与多场景适配
5. 开发效率与灵活性优化

## appauth4cj

场景：授权代码,动态客户端注册,通过高级配置控制用于授权的浏览器

### 1. AuthorizationRequest

#### 1.1 主要接口

``` AuthorizationRequest
public class AuthorizationRequest <: AuthorizationManagementRequest{
    /*
    * 获取作用域
    *
    * @return - Set<String>
    */
    public func getScopeSet(): Set<String>

    /*
    * 获取提示值
    *
    * @return - Set<String>
    */
    public func getPromptValues(): Set<String>

    /*
    * 获取ui设置值
    *
    * @return - Set<String>
    */
    public func getUiLocales(): Set<String>

    /*
    * 获取状态
    *
    * @return - String
    */
    public func getState(): String

    /*
    * 获取语言环境
    *
    * @return - Set<String>
    */
    public func getClaimsLocales(): Set<String>
    
    /*
    * 为持久存储或本地传输生成授权请求JSON
    *
    * @return - JsonObject
    */
    public override func jsonSerialize(): JsonObject
    
    /*
    * 为持久存储或本地传输生成授权请求JSON,将json转换成字符串
    *
    * @return - String
    */
    public override func jsonSerializeString(): String
    
    /*
    * 从JSON字符串中读取授权请求,如果提供的JSON与预期结构不匹配,则报错
    *
    * @param - json 包含授权请求的json对象
    *
    * @return - AuthorizationRequest
    */
    public static func jsonDeserialize(json: JsonObject): AuthorizationRequest
    
    /*
    * JSON字符串转换为JSON对象形式,在执行jsonDeserialize(json: JsonObject)方法
    *
    * @param - jsonStr 包含授权请求的json字符串
    *
    * @return - AuthorizationRequest
    */
    public static func jsonDeserialize(jsonStr: String): AuthorizationRequest
}

public class AuthorizationRequest_Builder {
    /*
    * 创建授权请求生成器
    *
    * @param - configuration 配置项
    * @param - clientId 客户端ID
    * @param - responseType 响应类型
    * @param - redirectUri 重定向Uri
    */
    public init(
        configuration: AuthorizationServiceConfiguration,
        clientId: String,
        responseType: String,
        redirectUri: Uri
    )
    
    /*
    * 设置授权请求生成器配置
    *
    * @param - configuration 授权请求生成器配置
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setAuthorizationServiceConfiguration(configuration: AuthorizationServiceConfiguration): AuthorizationRequest_Builder
    
    /*
    * 设置授权请求生成器客户端ID
    *
    * @param - clientId 客户端ID
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setClientId(clientId: String): AuthorizationRequest_Builder
    
    /*
    * 设置显示
    *
    * @param - display 显示
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setDisplay(display: String): AuthorizationRequest_Builder
    
    /*
    * 设置登录提示
    *
    * @param - loginHint 登录提示
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setLoginHint(loginHint: String): AuthorizationRequest_Builder
    
    /*
    * 设置提示
    *
    * @param - prompt 提示
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setPrompt(prompt: String): AuthorizationRequest_Builder
    
    /*
    * 设置提示值
    *
    * @param - promptValues 提示值
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setPromptValues(promptValues: Array<String>): AuthorizationRequest_Builder
    
    /*
    * 设置Ui本地语言
    *
    * @param - uiLocales Ui本地语言
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setUiLocales(uiLocales: String): AuthorizationRequest_Builder
    
    /*
    * 设置Ui本地语言值
    *
    * @param - promptValues Ui本地语言值集合
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setUiLocalesValues(uiLocalesValues: Array<String>): AuthorizationRequest_Builder
    
    /*
    * 设置响应类型
    *
    * @param - responseType 响应类型
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setResponseType(responseType: String): AuthorizationRequest_Builder
    
    /*
    * 设置重定向Uri
    *
    * @param - redirectUri 重定向Uri
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setRedirectUri(redirectUri: Uri): AuthorizationRequest_Builder
    
    /*
    * 设置范围
    *
    * @param - scope 范围
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setScope(scope: String): AuthorizationRequest_Builder
    
    /*
    * 设置范围值集合
    *
    * @param - scopes 范围值集合
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setScopes(scopes: Array<String>): AuthorizationRequest_Builder
    
    /*
    * 设置状态
    *
    * @param - state 状态
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setState(state: String): AuthorizationRequest_Builder
    
    /*
    * 设置一次性令牌
    *
    * @param - nonce 一次性令牌
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setNonce(nonce: String): AuthorizationRequest_Builder
    
    /*
    * 设置代码验证器
    *
    * @param - codeVerifier 代码验证器
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setCodeVerifier(codeVerifier: String): AuthorizationRequest_Builder
    
    /*
    * 设置代码验证器
    *
    * @param - codeVerifier 代码验证器
    * @param - codeVerifierChallenge 代码验证器验证
    * @param - codeVerifierChallengeMethod 代码验证器验证方法
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setCodeVerifier(codeVerifier: String, codeVerifierChallenge: String, codeVerifierChallengeMethod: String): AuthorizationRequest_Builder
    
    /*
    * 设置响应模式
    *
    * @param - responseMode 响应模式
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setResponseMode(responseMode: String): AuthorizationRequest_Builder
    
    /*
    * 设置claims
    *
    * @param - claims JSON对象
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setClaims(claims: JsonObject): AuthorizationRequest_Builder
    
    /*
    * 设置本地claims
    *
    * @param - claims 本地claims集合
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setClaimsLocales(claimsLocalesValues: Array<String>): AuthorizationRequest_Builder
    
    /*
    * 设置其他参数
    *
    * @param - additionalParameters 其他参数
    *
    * @return - AuthorizationRequest_Builder
    */
    public func setAdditionalParameters(additionalParameters: HashMap<String, String>): AuthorizationRequest_Builder
    
    /*
    * 返回 授权请求器
    *
    * @return - AuthorizationRequest
    */
    public func build(): AuthorizationRequest
}
```

### 2. AuthorizationResponse

#### 2.1 主要接口

```AuthorizationResponse
public class AuthorizationResponse <: AuthorizationManagementResponse {
    /*
    * 获取范围
    *
    * @return - Set<String>
    */
    public func getScopeSet(): Set<String>
    
    /*
    * 创建令牌交换请求
    *
    * @return - TokenRequest
    */
    public func createTokenExchangeRequest(): TokenRequest
    
    /*
    * 创建令牌交换请求
    *
    * @param - additionalExchangeParameters 其他交换参数
    *
    * @return - TokenRequest
    */
    public func createTokenExchangeRequest(additionalExchangeParameters: Map<String, String>): TokenRequest
    
    /*
    * 获取状态
    *
    * @return - String
    */
    public override func getState(): String
        
    /*
    * 返回为持久存储或本地传输授权请求的JSON字符串
    *
    * @return - String
    */
    public override func jsonSerializeString(): String
        
    /*
    * 返回为持久存储或本地传输授权请求的JSON
    *
    * @return - JsonObject
    */
    public override func jsonSerialize(): JsonObject
            
    /*
    * 从由生成的JSON中读取授权响应
    *
    * @param - json 授权响应的JSON对象
    *
    * @return - AuthorizationResponse
    */
    public static func jsonDeserialize(json: JsonObject): AuthorizationResponse
            
    /*
    * 从由生成的JSON字符串中读取授权响应
    *
    * @param - jsonStr 授权响应的JSON字符串
    *
    * @return - AuthorizationResponse
    */
    public static func jsonDeserialize(jsonStr: String): AuthorizationResponse
}

public class AuthorizationResponse_Builder {
    /*
    * 授权响应生成器初始化器
    *
    * @param - request 授权响应
    */
    public init(request: AuthorizationRequest)
    
    /*
    * 从uri中读取数据生成授权响应
    *
    * @param - uri AuthUri
    *
    * @return - AuthorizationResponse_Builder
    */
    public func fromUri(uri: AuthUri): AuthorizationResponse_Builder
    
    /*
    * 设置状态
    *
    * @param - state 状态
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setState(state: String): AuthorizationResponse_Builder
    
    /*
    * 设置令牌类型
    *
    * @param - tokenType 令牌类型
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setTokenType(tokenType: String): AuthorizationResponse_Builder
    
    /*
    * 设置授权码
    *
    * @param - authorizationCode 授权码
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setAuthorizationCode(authorizationCode: String): AuthorizationResponse_Builder
    
    /*
    * 设置访问令牌
    *
    * @param - accessToken 访问令牌
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setAccessToken(accessToken: String): AuthorizationResponse_Builder
    
    /*
    * 设置访问令牌有效期
    *
    * @param - expirationTime 访问令牌有效期
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setAccessTokenExpiresIn(expirationTime: Int64): AuthorizationResponse_Builder
    
    /*
    * 设置访问令牌过期时间
    *
    * @param - expirationTime 访问令牌过期时间
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setAccessTokenExpirationTime(expirationTime: Int64): AuthorizationResponse_Builder
    
    /*
    * 设置Id令牌
    *
    * @param - idToken Id令牌
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setIdToken(idToken: String): AuthorizationResponse_Builder
    
    /*
    * 设置范围
    *
    * @param - scope 范围值
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setScope(scope: String): AuthorizationResponse_Builder
    
    /*
    * 设置范围集合
    *
    * @param - scopes 范围值集合
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setScopes(scopes: Array<String>): AuthorizationResponse_Builder
    
    /*
    * 设置其他参数
    *
    * @param - additionalParameters 其他参数
    *
    * @return - AuthorizationResponse_Builder
    */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): AuthorizationResponse_Builder
    
    /*
    * AuthorizationResponse构造器
    *
    */
    public func build()
}
```

### 3. TokenRequest

#### 3.1 主要接口

```TokenRequest
public class TokenRequest {

    /*
    * 获取作用域集合
    * 
    * @return Set<String> 作用域集合
    */
    public func getScopeSet(): Set<String>
    
    /*
    * 获取请求参数
    * 
    * @return Map<String, String> 请求参数
    */
    public func getRequestParameters(): Map<String, String>
    
    /*
    * JSON序列化
    * 
    * @return JsonObject JSON对象
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * @return String JSON字符串
    */
    public func jsonSerializeString(): String
    
    /*
    * 从JSON反序列化
    * 
    * @param
    *   json - JsonObject JSON对象
    * 
    * @return TokenRequest 令牌请求
    */
    public static func jsonDeserialize(json: JsonObject): TokenRequest
    
    /*
    * 从JSON反序列化
    * 
    * @param
    *   json - String JSON字符串
    * 
    * @return TokenRequest 令牌请求
    */
    public static func jsonDeserialize(json: String): TokenRequest
}

public class TokenRequest_Builder {
    /**
     * 构造函数
     * @param configuration 授权服务配置
     * @param clientId 客户端id
     */
    public init(configuration: AuthorizationServiceConfiguration, clientId: String)

    /**
     * 设置配置信息
     * @param configuration 授权服务配置
     * @return TokenRequest_Builder对象
     */
    public func setConfiguration(configuration: AuthorizationServiceConfiguration): TokenRequest_Builder 
    
    /**
     * 设置客户端ID
     * @param clientId 客户端ID
     * @return TokenRequest_Builder对象
     * @throws NoneValueException 当客户端ID为空时抛出异常
     */
    public func setClientId(clientId: String): TokenRequest_Builder 

    /**
     * 设置nonce值
     * @param nonce nonce值
     * @return TokenRequest_Builder对象
     */
    public func setNonce(nonce: String): TokenRequest_Builder 

    /**
     * 设置授权类型
     * @param grantType 授权类型
     * @return TokenRequest_Builder对象
     * @throws NoneValueException 当授权类型为空时抛出异常
     */
    public func setGrantType(grantType: String): TokenRequest_Builder 

    /**
     * 设置重定向URI
     * @param redirectUri 重定向URI
     * @return TokenRequest_Builder对象
     */
    public func setRedirectUri(redirectUri: AuthUri): TokenRequest_Builder 

    /**
     * 设置作用域
     * @param scope 作用域
     * @return TokenRequest_Builder对象
     */
    public func setScope(scope: String): TokenRequest_Builder 

    /**
     * 设置作用域数组
     * @param scopes 作用域数组
     * @return TokenRequest_Builder对象
     */
    public func setScopes(scopes: Array<String>): TokenRequest_Builder 

    /**
     * 设置授权码
     * @param authorizationCode 授权码
     * @return TokenRequest_Builder对象
     * @throws NoneValueException 当授权码为空时抛出异常
     */
    public func setAuthorizationCode(authorizationCode: String): TokenRequest_Builder 

    /**
     * 设置刷新令牌
     * @param refreshToken 刷新令牌
     * @return TokenRequest_Builder对象
     * @throws NoneValueException 当刷新令牌为空时抛出异常
     */
    public func setRefreshToken(refreshToken: String): TokenRequest_Builder 

    /**
     * 设置代码验证器
     * @param codeVerifier 代码验证器
     * @return TokenRequest_Builder对象
     */
    public func setCodeVerifier(codeVerifier: String): TokenRequest_Builder 

    /**
     * 设置附加参数
     * @param additionalParameters 附加参数
     * @return TokenRequest_Builder对象
     */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): TokenRequest_Builder 

    /**
     * 构建TokenRequest对象
     * @return TokenRequest对象
     * @throws NoneValueException 当必要参数缺失时抛出异常
     * @throws IllegalStateException 当授权类型无法推断时抛出异常
     */
    public func build(): TokenRequest 
}
```

### 4. TokenResponse

#### 4.1 主要接口

```TokenResponse
public class TokenResponse {
    
    /*
    * 获取作用域集合
    * 
    * @return Set<String> 作用域集合
    */
    public func getScopeSet(): Set<String>
    
    /*
    * JSON序列化
    * 
    * @return JsonObject JSON对象
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * @return String JSON字符串
    */
    public func jsonSerializeString(): String
    
    /*
    * 从JSON反序列化
    * 
    * @param
    *   json - JsonObject JSON对象
    * 
    * @return TokenResponse 令牌响应
    */
    public static func jsonDeserialize(json: JsonObject): TokenResponse
    
    /*
    * 从JSON字符串反序列化
    * 
    * @param
    *   jsonStr - String JSON字符串
    * 
    * @return TokenResponse 令牌响应
    */
    public static func jsonDeserialize(jsonStr: String): TokenResponse
}

public class TokenResponse_Builder {
    /**
     * 构造函数
     * @param request token请求对象
     */
    public init(request: TokenRequest)

    /**
     * 从JSON字符串构建TokenResponse
     * @param jsonStr JSON字符串
     * @return TokenResponse_Builder对象
     */
    public func fromResponseJsonString(jsonStr: String): TokenResponse_Builder

    /**
     * 从JSON对象构建TokenResponse
     * @param json JSON对象
     * @return TokenResponse_Builder对象
     */
    public func fromResponseJson(json: JsonObject): TokenResponse_Builder

    /**
     * 设置请求
     * @param request TokenRequest对象
     * @return TokenResponse_Builder对象
     */
    public func setRequest(request: TokenRequest): TokenResponse_Builder

    /**
     * 设置令牌类型
     * @param tokenType 令牌类型
     * @return TokenResponse_Builder对象
     * @throws NoneValueException 当令牌类型为空时抛出异常
     */
    public func setTokenType(tokenType: String): TokenResponse_Builder 

    /**
     * 设置访问令牌
     * @param accessToken 访问令牌
     * @return TokenResponse_Builder对象
     * @throws NoneValueException 当访问令牌为空时抛出异常
     */
    public func setAccessToken(accessToken: String): TokenResponse_Builder

    /**
     * 设置访问令牌过期时间，相对于当前系统时间，单位s
     * @param expiresAt 过期时间
     * @return TokenResponse_Builder对象
     */
    public func setAccessTokenExpiresIn(expiresAt: Int64): TokenResponse_Builder

    /**
     * 设置访问令牌过期时间，具体的时间戳
     * @param expiresAt 过期时间
     * @return TokenResponse_Builder对象
     */
    public func setAccessTokenExpirationTime(expiresAt: Int64): TokenResponse_Builder

    /**
     * 设置ID令牌
     * @param idToken ID令牌
     * @return TokenResponse_Builder对象
     * @throws NoneValueException 当ID令牌为空时抛出异常
     */
    public func setIdToken(idToken: String): TokenResponse_Builder 

    /**
     * 设置刷新令牌
     * @param refreshToken 刷新令牌
     * @return TokenResponse_Builder对象
     * @throws NoneValueException 当刷新令牌为空时抛出异常
     */
    public func setRefreshToken(refreshToken: String): TokenResponse_Builder

    /**
     * 设置作用域
     * @param scope 作用域
     * @return TokenResponse_Builder对象
     */
    public func setScope(scope: String): TokenResponse_Builder 

    /**
     * 设置作用域数组
     * @param scopes 作用域数组
     * @return TokenResponse_Builder对象
     */
    public func setScopes(scopes: Array<String>): TokenResponse_Builder

    /**
     * 设置附加参数
     * @param additionalParameters 附加参数
     * @return TokenResponse_Builder对象
     */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): TokenResponse_Builder

    /**
     * 构建TokenResponse对象
     * @return TokenResponse对象
     */
    public func build(): TokenResponse
}
```

### 5. AuthState 

#### 5.1 主要接口

```AuthState
public class AuthState {
    
    /*
    * 使用配置初始化
    * 
    * @param
    *   config - AuthorizationServiceConfiguration 授权服务配置
    */
    public init(config: AuthorizationServiceConfiguration)
    
    /*
    * 使用授权响应或错误初始化
    * 
    * @param
    *   authResponse - AuthorizationResponse? 授权响应
    *   authError - AuthorizationException? 授权错误
    */
    public init(authResponse: ?AuthorizationResponse, authError: ?AuthorizationException)
    
    /*
    * 使用注册响应初始化
    * 
    * @param
    *   regResponse - RegistrationResponse? 注册响应
    */
    public init(regResponse: ?RegistrationResponse)
    
    /*
    * 使用授权响应、令牌响应或授权异常初始化
    * 
    * @param
    *   authResponse - AuthorizationResponse? 授权响应
    *   tokenResponse - TokenResponse? 令牌响应
    *   authException - AuthorizationException? 授权异常
    */
    public init(authResponse: ?AuthorizationResponse, tokenResponse: ?TokenResponse, authException: ?AuthorizationException)
    
    /*
    * 获取刷新令牌
    * 
    * @return String 刷新令牌
    */
    public func getRefreshToken(): String
    
    /*
    * 获取作用域
    * 
    * @return String 作用域
    */
    public func getScope(): String
    
    /*
    * 获取作用域集合
    * 
    * @return Set<String> 作用域集合
    */
    public func getScopeSet(): Set<String>
    
    /*
    * 获取最后的授权响应
    * 
    * @return Option<AuthorizationResponse> 最后的授权响应
    */
    public func getLastAuthorizationResponse(): Option<AuthorizationResponse>
    
    /*
    * 获取最后的令牌响应
    * 
    * @return Option<TokenResponse> 最后的令牌响应
    */
    public func getLastTokenResponse(): Option<TokenResponse>
    
    /*
    * 获取最后的注册响应
    * 
    * @return Option<RegistrationResponse> 最后的注册响应
    */
    public func getLastRegistrationResponse(): Option<RegistrationResponse>
    
    /*
    * 获取授权服务配置
    * 
    * @return AuthorizationServiceConfiguration 授权服务配置
    */
    public func getAuthorizationServiceConfiguration(): AuthorizationServiceConfiguration
    
    /*
    * 获取访问令牌
    * 
    * @return String 访问令牌
    */
    public func getAccessToken(): String
    
    /*
    * 获取访问令牌过期时间
    * 
    * @return Int64 访问令牌过期时间
    */
    public func getAccessTokenExpirationTime(): Int64
    
    /*
    * 获取ID令牌
    * 
    * @return String ID令牌
    */
    public func getIdToken(): String
    
    /*
    * 获取解析后的ID令牌
    * 
    * @return Option<IdToken> 解析后的ID令牌
    */
    public func getParsedIdToken(): Option<IdToken>
    
    /*
    * 获取客户端密钥
    * 
    * @return String 客户端密钥
    */
    public func getClientSecret(): String
    
    /*
    * 获取客户端密钥过期时间
    * 
    * @return Int64 客户端密钥过期时间
    */
    public func getClientSecretExpirationTime(): Int64
    
    /*
    * 检查是否已授权
    * 
    * @return Bool 是否已授权
    */
    public func isAuthorized(): Bool
    
    /*
    * 获取授权异常
    * 
    * @return Option<AuthorizationException> 授权异常
    */
    public func getAuthorizationException(): Option<AuthorizationException>
    
    /*
    * 检查是否需要刷新令牌
    * 
    * @return Bool 是否需要刷新令牌
    */
    public func getNeedsTokenRefresh(): Bool
    
    /*
    * 设置是否需要刷新令牌
    * 
    * @param
    *   needsTokenRefresh - Bool 是否需要刷新令牌
    */
    public func setNeedsTokenRefresh(needsTokenRefresh: Bool): Unit
    
    /*
    * 检查客户端密钥是否已过期
    * 
    * @return Bool 客户端密钥是否已过期
    */
    public func hasClientSecretExpired(): Bool
    
    /*
    * 更新授权响应或错误
    * 
    * @param
    *   authResponse - AuthorizationResponse? 授权响应
    *   authError - AuthorizationException? 授权错误
    */
    public func update(authResponse: ?AuthorizationResponse, authError: ?AuthorizationException): Unit
    
    /*
    * 更新令牌响应或错误
    * 
    * @param
    *   tokenResponse - TokenResponse? 令牌响应
    *   authError - AuthorizationException? 授权错误
    */
    public func update(tokenResponse: ?TokenResponse, authError: ?AuthorizationException): Unit
    
    /*
    * 更新注册响应
    * 
    * @param
    *   regResponse - RegistrationResponse? 注册响应
    */
    public func update(regResponse: ?RegistrationResponse): Unit
    
    /*
    * 令牌刷新
    * 
    * @param
    *   service - AuthorizationService? 授权服务
    *   action - AuthStateAction? 授权状态操作
    */
    public func performActionWithFreshTokens(service: ?AuthorizationService, action: ?AuthStateAction): Unit
    
    /*
    * 令牌刷新
    * 
    * @param
    *   service - AuthorizationService? 授权服务
    *   clientAuth - ClientAuthentication? 客户端认证
    *   action - AuthStateAction? 授权状态操作
    */
    public func performActionWithFreshTokens(service: ?AuthorizationService, clientAuth: ?ClientAuthentication, action: ?AuthStateAction): Unit
    
    /*
    * 令牌刷新
    * 
    * @param
    *   service - AuthorizationService? 授权服务
    *   refreshTokenAdditionalParams - Map<String, String> 刷新令牌附加参数
    *   action - AuthStateAction? 授权状态操作
    */
    public func performActionWithFreshTokens(service: ?AuthorizationService, refreshTokenAdditionalParams: Map<String, String>, action: ?AuthStateAction): Unit
    
    /*
    * 令牌刷新
    * 
    * @param
    *   service - AuthorizationService? 授权服务
    *   clientAuth - ClientAuthentication? 客户端认证
    *   refreshTokenAdditionalParams - Map<String, String> 刷新令牌附加参数
    *   action - AuthStateAction? 授权状态操作
    */
    public func performActionWithFreshTokens(service: ?AuthorizationService, clientAuth: ?ClientAuthentication, refreshTokenAdditionalParams: Map<String, String>, action: ?AuthStateAction): Unit
    
    /*
    * 创建令牌刷新请求
    * 
    * @return TokenRequest 令牌刷新请求
    */
    public func createTokenRefreshRequest(): TokenRequest
    
    /*
    * 创建令牌刷新请求
    * 
    * @param
    *   additionalParameters - Map<String, String> 附加参数
    * 
    * @return TokenRequest 令牌刷新请求
    */
    public func createTokenRefreshRequest(additionalParameters: Map<String, String>): TokenRequest
    
    /*
    * JSON序列化
    * 
    * @return JsonObject JSON对象
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * @return String JSON字符串
    */
    public func jsonSerializeString(): String
    
    /*
    * 从JSON反序列化
    * 
    * @param
    *   json - JsonObject JSON对象
    * 
    * @return AuthState 授权状态
    */
    public static func jsonDeserialize(json: JsonObject): AuthState
    
    /*
    * 从JSON字符串反序列化
    * 
    * @param
    *   jsonStr - String JSON字符串
    * 
    * @return AuthState 授权状态
    */
    public static func jsonDeserialize(jsonStr: String): AuthState
    
    /*
    * 获取客户端认证
    * 
    * @return ClientAuthentication 客户端认证
    */
    public func getClientAuthentication(): ClientAuthentication

}

```

### 6. RegistrationRequest

#### 6.1 主要接口

```RegistrationRequest
public class RegistrationRequest {

    /*
    * 转换为JSON字符串
    * 
    * @return String JSON字符串
    */
    public func toJsonString(): String
    
    /*
    * JSON序列化
    * 
    * @return JsonObject JSON对象
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * @return String JSON字符串
    */
    public func jsonSerializeString(): String
    
    /*
    * JSON序列化参数
    * 
    * @return JsonObject JSON对象
    */
    public func jsonSerializeParams(): JsonObject
    
    /*
    * 从JSON反序列化
    * 
    * @param
    *   json - JsonObject JSON对象
    */
    public static func jsonDeserialize(json: JsonObject)
    
    /*
    * 从JSON字符串反序列化
    * 
    * @param
    *   jsonStr - String JSON字符串
    */
    public static func jsonDeserialize(jsonStr: String)

}

public class RegistrationRequest_Builder {
  
    /**
     * 构造一个新的RegistrationRequest_Builder
     *
     * @param configuration 授权服务配置
     * @param redirectUri 重定向URI列表
     * @throws NoneValueException 如果redirectUri为空
     */
    public init(configuration: AuthorizationServiceConfiguration, redirectUri: ArrayList<AuthUri>)

    /**
     * 设置授权服务配置
     *
     * @param configuration 要设置的授权服务配置
     * @return 此构建器实例，用于方法链调用
     */
    public func setConfiguration(configuration: AuthorizationServiceConfiguration): RegistrationRequest_Builder

    /**
     * 设置重定向URI
     *
     * @param redirectUri 要设置的重定向URI列表
     * @return 此构建器实例，用于方法链调用
     * @throws NoneValueException 如果redirectUri为空
     */
    public func name(redirectUri: ArrayList<AuthUri>): RegistrationRequest_Builder

    /**
     * 设置响应类型
     *
     * @param responseTypeValues 要设置的响应类型列表
     * @return 此构建器实例，用于方法链调用
     */
    public func setResponseTypeValues(responseTypeValues: ArrayList<String>): RegistrationRequest_Builder

    /**
     * 设置授权类型
     *
     * @param grantTypeValues 要设置的授权类型列表
     * @return 此构建器实例，用于方法链调用
     */
    public func setGrantTypeValues(grantTypeValues: ArrayList<String>): RegistrationRequest_Builder

    /**
     * 设置主题类型
     *
     * @param subjectType 要设置的主题类型
     * @return 此构建器实例，用于方法链调用
     */
    public func setSubjectType(subjectType: String): RegistrationRequest_Builder

    /**
     * 设置JWKS URI
     *
     * @param jwksUri 要设置的JWKS URI
     * @return 此构建器实例，用于方法链调用
     */
    public func setJwksUri(jwksUri: AuthUri): RegistrationRequest_Builder

    /**
     * 设置JWKS
     *
     * @param jwks 要设置的JWKS JsonObject
     * @return 此构建器实例，用于方法链调用
     */
    public func setJwks(jwks: JsonObject): RegistrationRequest_Builder

    /**
     * 设置令牌端点认证方法
     *
     * @param tokenEndpointAuthenticationMethod 要设置的令牌端点认证方法
     * @return 此构建器实例，用于方法链调用
     */
    public func setTokenEndpointAuthenticationMethod(tokenEndpointAuthenticationMethod: String): RegistrationRequest_Builder

    /**
     * 设置附加参数
     *
     * @param additionalParameters 要设置的附加参数映射
     * @return 此构建器实例，用于方法链调用
     */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): RegistrationRequest_Builder

    /**
     * 使用配置的参数构建RegistrationRequest实例
     *
     * @return RegistrationRequest实例
     */
    public func build(): RegistrationRequest
}
```

### 7. RegistrationResponse

#### 7.1 主要接口 

```RegistrationResponse
public class RegistrationResponse {

    /*
    * 从JSON反序列化
    * 
    * @param
    *   request - RegistrationRequest 注册请求
    *   jsonStr - String JSON字符串
    * 
    * @return RegistrationResponse 注册响应
    */
    public static func fromJson(request: RegistrationRequest, jsonStr: String): RegistrationResponse
    
    /*
    * 从JSON反序列化
    * 
    * @param
    *   request - RegistrationRequest 注册请求
    *   json - JsonObject JSON对象
    * 
    * @return RegistrationResponse 注册响应
    */
    public static func fromJson(request: RegistrationRequest, json: JsonObject): RegistrationResponse
    
    /*
    * JSON序列化
    * 
    * @return JsonObject JSON对象
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * @return String JSON字符串
    */
    public func jsonSerializeString(): String
    
    /*
    * 从JSON反序列化
    * 
    * @param
    *   json - JsonObject JSON对象
    * 
    * @return RegistrationResponse 注册响应
    */
    public static func jsonDeserialize(json: JsonObject): RegistrationResponse
    
    /*
    * 从JSON字符串反序列化
    * 
    * @param
    *   jsonStr - String JSON字符串
    * 
    * @return RegistrationResponse 注册响应
    */
    public static func jsonDeserialize(jsonStr: String): RegistrationResponse
    
    /*
    * 检查客户端密钥是否已过期
    * 
    * @return Bool 客户端密钥是否已过期
    */
    public func hasClientSecretExpired(): Bool

}

public class RegistrationResponse_Builder {
    
    /**
     * 构造一个新的RegistrationResponse_Builder
     *
     * @param request 注册请求对象
     */
    public init(request: RegistrationRequest)

    /**
     * 设置注册请求对象
     *
     * @param request 要设置的注册请求对象
     * @return 此构建器实例，用于方法链调用
     */
    public func setRequest(request: RegistrationRequest): RegistrationResponse_Builder

    /**
     * 设置客户端ID
     *
     * @param clientId 要设置的客户端ID
     * @return 此构建器实例，用于方法链调用
     * @throws NoneValueException 如果客户端ID为空
     */
    public func setClientId(clientId: String): RegistrationResponse_Builder

    /**
     * 设置客户端ID颁发时间
     *
     * @param clientIdIssuedAt 要设置的客户端ID颁发时间
     * @return 此构建器实例，用于方法链调用
     */
    public func setClientIdIssuedAt(clientIdIssuedAt: Int64): RegistrationResponse_Builder

    /**
     * 设置客户端密钥
     *
     * @param clientSecret 要设置的客户端密钥
     * @return 此构建器实例，用于方法链调用
     */
    public func setClientSecret(clientSecret: String): RegistrationResponse_Builder 

    /**
     * 设置客户端密钥过期时间
     *
     * @param clientSecretExpiresAt 要设置的客户端密钥过期时间
     * @return 此构建器实例，用于方法链调用
     */
    public func setClientSecretExpiresAt(clientSecretExpiresAt: Int64): RegistrationResponse_Builder

    /**
     * 设置注册访问令牌
     *
     * @param registrationAccessToken 要设置的注册访问令牌
     * @return 此构建器实例，用于方法链调用
     */
    public func setRegistrationAccessToken(registrationAccessToken: String): RegistrationResponse_Builder 

    /**
     * 设置令牌端点认证方法
     *
     * @param tokenEndpointAuthMethod 要设置的令牌端点认证方法
     * @return 此构建器实例，用于方法链调用
     */
    public func setTokenEndpointAuthMethod(tokenEndpointAuthMethod: String): RegistrationResponse_Builder

    /**
     * 设置注册客户端URI
     *
     * @param registrationClientUri 要设置的注册客户端URI
     * @return 此构建器实例，用于方法链调用
     */
    public func setRegistrationClientUri(registrationClientUri: Option<AuthUri>): RegistrationResponse_Builder 

    /**
     * 设置附加参数
     *
     * @param additionalParameters 要设置的附加参数映射
     * @return 此构建器实例，用于方法链调用
     */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): RegistrationResponse_Builder 

    /**
     * 构建RegistrationResponse实例
     *
     * @return 新的RegistrationResponse实例
     */
    public func build(): RegistrationResponse

    /**
     * 从JSON字符串解析响应数据
     *
     * @param jsonStr 用于解析的JSON字符串
     * @return 此构建器实例，用于方法链调用
     * @throws NoneValueException 如果输入字符串为空
     */
    public func fromResponseJsonString(jsonStr: String): RegistrationResponse_Builder

    /**
     * 从JSON对象解析响应数据
     *
     * @param json 用于解析的JSON对象
     * @return 此构建器实例，用于方法链调用
     * @throws IllegalArgumentException 如果JSON中缺少必需字段
     */
    public func fromResponseJson(json: JsonObject): RegistrationResponse_Builder
}
```

### 8. EndSessionRequest

#### 8.1 主要接口

```EndSessionRequest
public class EndSessionRequest <: AuthorizationManagementRequest {
    /*
    * 获取状态值
    *
    * @return - String
    */
    public override func getState(): String
    
    /*
    * 获取登出后的重定向Uri
    *
    * @return - ?AuthUri
    */
    public func gePostLogoutRedirectUri(): ?AuthUri
    
    /*
    * 获取ID Token提示
    *
    * @return - ?String
    */
    public func getIdTokenHint(): ?String
    
    /*
    * 获取UI语言环境集合
    *
    * @return - Set<String>
    */
    public func getUiLocales(): Set<String>
    
    /*
    * 获取额外参数
    *
    * @return - Map<String, String>
    */
    public func geAdditionalParameters(): Map<String, String>
    
    /*
    * 构建结束会话请求的Uri
    *
    * @return - AuthUri
    */
    public func toUri(): AuthUri
    
    /*
    * 序列化为JSON对象
    *
    * @return - JsonObject
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * 序列化为JSON字符串
    *
    * @return - String
    */
    public func jsonSerializeString(): String
    
    /*
    * 从JSON对象反序列化为EndSessionRequest对象
    *
    * @param - json JSON对象
    *
    * @return - EndSessionRequest
    */
    public static func jsonDeserialize(json: JsonObject): EndSessionRequest
    
    /*
    * 从JSON字符串反序列化为EndSessionRequest对象
    *
    * @param - jsonStr JSON字符串
    *
    * @return - EndSessionRequest
    */
    public static func jsonDeserialize(jsonStr: String): EndSessionRequest

}

public class EndSessionRequest_Builder {

    /*
    * 创建结束会话请求构建器
    *
    * @param - configuration 授权服务配置
    */
    public init(configuration: AuthorizationServiceConfiguration)
    
    /*
    * 设置ID Token提示
    *
    * @param - idTokenHint ID Token提示
    *
    * @return - EndSessionRequest_Builder
    */
    public func setIdTokenHint(idTokenHint: String): EndSessionRequest_Builder
    
    /*
    * 设置登出后重定向Uri
    *
    * @param - postLogoutRedirectUri 登出后重定向Uri
    *
    * @return - EndSessionRequest_Builder
    */
    public func setPostLogoutRedirectUri(postLogoutRedirectUri: AuthUri): EndSessionRequest_Builder
    
    /*
    * 设置状态
    *
    * @param - state 状态
    *
    * @return - EndSessionRequest_Builder
    */
    public func setState(state: String): EndSessionRequest_Builder
    
    /*
    * 设置UI语言环境
    *
    * @param - uiLocales UI语言环境
    *
    * @return - EndSessionRequest_Builder
    */
    public func setUiLocales(uiLocales: String): EndSessionRequest_Builder
    
    /*
    * 设置UI语言环境值集合
    *
    * @param - uiLocalesValues UI语言环境值集合
    *
    * @return - EndSessionRequest_Builder
    */
    public func setUiLocalesValues(uiLocalesValues: Array<String>): EndSessionRequest_Builder
    
    /*
    * 设置额外参数
    *
    * @param - additionalParameters 额外参数
    *
    * @return - EndSessionRequest_Builder
    */
    public func setAdditionalParameters(additionalParameters: Map<String, String>): EndSessionRequest_Builder
    
    /*
    * 构建EndSessionRequest对象
    *
    * @return - EndSessionRequest
    */
    public func build(): EndSessionRequest
}

```

### 9. EndSessionResponse

#### 9.1 主要接口

```EndSessionResponse
public class EndSessionResponse <: AuthorizationManagementResponse {
    /*
    * 创建结束会话响应
    *
    * @param - request 结束会话请求
    * @param - state 状态
    */
    public init(request: EndSessionRequest, state: String)
    
    /*
    * 获取状态
    *
    * @return - String
    */
    public func getState(): String
    
    /*
    * 序列化为JSON对象
    *
    * @return - JsonObject
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * 从JSON对象反序列化为EndSessionResponse对象
    *
    * @param - json JSON对象
    *
    * @return - EndSessionResponse
    */
    public static func jsonDeserialize(json: JsonObject): EndSessionResponse
    
    /*
    * 从JSON字符串反序列化为EndSessionResponse对象
    *
    * @param - jsonStr JSON字符串
    *
    * @return - EndSessionResponse
    */
    public static func jsonDeserialize(jsonStr: String): EndSessionResponse
    
}
    
public class EndSessionResponse_Builder {
    
    /*
    * 创建结束会话响应构建器
    *
    * @param - request 结束会话请求
    */
    public init(request: EndSessionRequest)
    
    /*
    * 从Uri创建结束会话响应构建器
    *
    * @param - uri 授权Uri
    *
    * @return - EndSessionResponse_Builder
    */
    public func fromUri(uri: AuthUri): EndSessionResponse_Builder
    
    /*
    * 设置状态
    *
    * @param - state 状态
    *
    * @return - EndSessionResponse_Builder
    */
    public func setState(state: String): EndSessionResponse_Builder
    
    /*
    * 构建EndSessionResponse对象
    *
    * @return - EndSessionResponse
    */
    public func build()
}
```

### 10. AuthorizationServiceConfiguration

#### 10.1 主要接口

```AuthorizationServiceConfiguration
public class AuthorizationServiceConfiguration {
    
    /*
    * 使用授权端点和令牌端点初始化
    * 
    * @param
    *   authorizationEndpoint - AuthUri 授权端点
    *   tokenEndpoint - AuthUri 令牌端点
    */
    public init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri)
    
    /*
    * 使用授权端点、令牌端点和注册端点初始化
    * 
    * @param
    *   authorizationEndpoint - AuthUri 授权端点
    *   tokenEndpoint - AuthUri 令牌端点
    *   registrationEndpoint - ?AuthUri 注册端点
    */
    public init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri, registrationEndpoint: ?AuthUri)
    
    /*
    * 使用授权端点、令牌端点、注册端点和结束会话端点初始化
    * 
    * @param
    *   authorizationEndpoint - AuthUri 授权端点
    *   tokenEndpoint - AuthUri 令牌端点
    *   registrationEndpoint - ?AuthUri 注册端点
    *   endSessionEndpoint - ?AuthUri 结束会话端点
    */
    public init(authorizationEndpoint: AuthUri, tokenEndpoint: AuthUri, registrationEndpoint: ?AuthUri, endSessionEndpoint: ?AuthUri)
    
    /*
    * 使用发现文档初始化
    * 
    * @param
    *   discoveryDoc - AuthorizationServiceDiscovery 发现文档
    */
    public init(discoveryDoc: AuthorizationServiceDiscovery)
    
    /*
    * 转换为JSON
    * 
    * @return JsonObject JSON对象
    */
    public func toJson(): JsonObject
    
    /*
    * 转换为JSON字符串
    * 
    * @return String JSON字符串
    */
    public func toJsonString(): String
    
    /*
    * 从JSON反序列化
    * 
    * @param
    *   json - JsonObject JSON对象
    * 
    * @return AuthorizationServiceConfiguration 授权服务配置
    */
    public static func fromJson(json: JsonObject): AuthorizationServiceConfiguration
    
    /*
    * 从JSON字符串反序列化
    * 
    * @param
    *   jsonStr - String JSON字符串
    * 
    * @return AuthorizationServiceConfiguration 授权服务配置
    */
    public static func fromJson(jsonStr: String): AuthorizationServiceConfiguration
    
    /*
    * 通过网络请求获取配置信息
    * 
    * @param
    *   openIdConnectDiscoveryUri - AuthUri 获取配置信息的地址
    *   callback - (?AuthorizationServiceConfiguration, ?AuthorizationException) -> Unit 请求回调方法
    */
    public static func fetchFromUrl(openIdConnectDiscoveryUri: AuthUri, callback: (?AuthorizationServiceConfiguration, ?AuthorizationException) -> Unit): Unit
}
```

### 11. AuthorizationServiceDiscovery

#### 11.1 主要接口

```AuthorizationServiceDiscovery
public class AuthorizationServiceDiscovery {

    /*
    * 通过发现文档初始化
    * 
    * @param
    *   discoveryDoc - JSONObject 发现文档
    * 
    * 异常:
    *   JSONException - JSON解析异常
    *   MissingArgumentException - 缺少必要字段异常
    */
    public init(discoveryDoc: JsonObject)
  
    /*
    * 获取发行方
    * 
    * @return String 发行方
    */
    public func getIssuer(): String
    
    /*
    * 获取授权端点
    * 
    * @return AuthUri 授权端点
    */
    public func getAuthorizationEndpoint(): AuthUri
    
    /*
    * 获取令牌端点
    * 
    * @return AuthUri 令牌端点
    */
    public func getTokenEndpoint(): AuthUri
    
    /*
    * 获取结束会话端点
    * 
    * @return AuthUri 结束会话端点
    */
    public func getEndSessionEndpoint(): AuthUri
    
    /*
    * 获取用户信息端点
    * 
    * @return AuthUri 用户信息端点
    */
    public func getUserinfoEndpoint(): AuthUri
    
    /*
    * 获取JWKS URI
    * 
    * @return AuthUri JWKS URI
    */
    public func getJwksUri(): AuthUri
    
    /*
    * 获取注册端点
    * 
    * @return AuthUri 注册端点
    */
    public func getRegistrationEndpoint(): AuthUri
    
    /*
    * 获取支持的作用域
    * 
    * @return Array<String> 支持的作用域
    */
    public func getScopesSupported(): Array<String>
    
    /*
    * 获取支持的响应类型
    * 
    * @return Array<String> 支持的响应类型
    */
    public func getResponseTypesSupported(): Array<String>
    
    /*
    * 获取支持的响应模式
    * 
    * @return Array<String> 支持的响应模式
    */
    public func getResponseModesSupported(): Array<String>
    
    /*
    * 获取支持的授权类型
    * 
    * @return Array<String> 支持的授权类型
    */
    public func getGrantTypesSupported(): Array<String>
    
    /*
    * 获取支持的ACR值
    * 
    * @return Array<String> 支持的ACR值
    */
    public func getAcrValuesSupported(): Array<String>
    
    /*
    * 获取支持的主题类型
    * 
    * @return Array<String> 支持的主题类型
    */
    public func getSubjectTypesSupported(): Array<String>
    
    /*
    * 获取支持的ID令牌签名算法值
    * 
    * @return Array<String> 支持的ID令牌签名算法值
    */
    public func getIdTokenSigningAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的ID令牌加密算法值
    * 
    * @return Array<String> 支持的ID令牌加密算法值
    */
    public func getIdTokenEncryptionAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的ID令牌加密编码值
    * 
    * @return Array<String> 支持的ID令牌加密编码值
    */
    public func getIdTokenEncryptionEncodingValuesSupported(): Array<String>
    
    /*
    * 获取支持的用户信息签名算法值
    * 
    * @return Array<String> 支持的用户信息签名算法值
    */
    public func getUserinfoSigningAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的用户信息加密算法值
    * 
    * @return Array<String> 支持的用户信息加密算法值
    */
    public func getUserinfoEncryptionAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的用户信息加密编码值
    * 
    * @return Array<String> 支持的用户信息加密编码值
    */
    public func getUserinfoEncryptionEncodingValuesSupported(): Array<String>
    
    /*
    * 获取支持的请求对象签名算法值
    * 
    * @return Array<String> 支持的请求对象签名算法值
    */
    public func getRequestObjectSigningAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的请求对象加密算法值
    * 
    * @return Array<String> 支持的请求对象加密算法值
    */
    public func getRequestObjectEncryptionAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的请求对象加密编码值
    * 
    * @return Array<String> 支持的请求对象加密编码值
    */
    public func getRequestObjectEncryptionEncodingValuesSupported(): Array<String>
    
    /*
    * 获取支持的令牌端点认证方法
    * 
    * @return Array<String> 支持的令牌端点认证方法
    */
    public func getTokenEndpointAuthMethodsSupported(): Array<String>
    
    /*
    * 获取支持的令牌端点认证签名算法值
    * 
    * @return Array<String> 支持的令牌端点认证签名算法值
    */
    public func getTokenEndpointAuthSigningAlgorithmValuesSupported(): Array<String>
    
    /*
    * 获取支持的显示值
    * 
    * @return Array<String> 支持的显示值
    */
    public func getDisplayValuesSupported(): Array<String>
    
    /*
    * 获取支持的声明类型
    * 
    * @return Array<String> 支持的声明类型
    */
    public func getClaimTypesSupported(): Array<String>
    
    /*
    * 获取支持的声明
    * 
    * @return Array<String> 支持的声明
    */
    public func getClaimsSupported(): Array<String>
    
    /*
    * 获取服务文档
    * 
    * @return AuthUri 服务文档
    */
    public func getServiceDocumentation(): AuthUri
    
    /*
    * 获取支持的声明语言环境
    * 
    * @return Array<String> 支持的声明语言环境
    */
    public func getClaimsLocalesSupported(): Array<String>
    
    /*
    * 获取支持的UI语言环境
    * 
    * @return Array<String> 支持的UI语言环境
    */
    public func getUiLocalesSupported(): Array<String>
    
    /*
    * 检查是否支持声明参数
    * 
    * @return Bool 是否支持声明参数
    */
    public func isClaimsParameterSupported(): Bool
    
    /*
    * 检查是否支持请求参数
    * 
    * @return Bool 是否支持请求参数
    */
    public func isRequestParameterSupported(): Bool
    
    /*
    * 检查是否支持请求URI参数
    * 
    * @return Bool 是否支持请求URI参数
    */
    public func isRequestUriParameterSupported(): Bool
    
    /*
    * 检查是否需要请求URI注册
    * 
    * @return Bool 是否需要请求URI注册
    */
    public func requireRequestUriRegistration(): Bool
    
    /*
    * 获取操作策略URI
    * 
    * @return AuthUri 操作策略URI
    */
    public func getOpPolicyUri(): AuthUri
    
    /*
    * 获取操作服务条款URI
    * 
    * @return AuthUri 操作服务条款URI
    */
    public func getOpTosUri(): AuthUri

}
```

### 12. AuthorizationManagementRequest

#### 12.1 主要接口

```AuthorizationManagementRequest
public interface AuthorizationManagementRequest {
    /*
    * JSON序列化
    * 
    * @return JsonObject JSON对象
    */
    func jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * @return String JSON字符串
    */
    func jsonSerializeString(): String
    
    /*
    * 获取状态
    * 
    * @return String 状态
    */
    func getState(): String
    
    /*
    * 转换为URI
    * 
    * @return Uri URI对象
    */
    func toUri(): Uri
}
```

### 13. AuthorizationManagementResponse

#### 13.1 主要接口

```AuthorizationManagementResponse
public abstract class AuthorizationManagementResponse {
    /*
    * 获取状态
    * 
    * @return String 状态
    */
    public func getState(): String
    
    /*
    * JSON序列化
    * 
    * @return JsonObject JSON对象
    */
    public func jsonSerialize(): JsonObject
    
    /*
    * JSON序列化为字符串
    * 
    * @return String JSON字符串
    */
    public open func jsonSerializeString(): String

}
```

### 14. AuthorizationManagementUtil

#### 14.1 主要接口

```AuthorizationManagementUtil
public class AuthorizationManagementUtil {

    /*
    * 生成随机状态
    * 
    * @return String 随机状态
    */
    public static func generateRandomState(): String
    
    /*
    * 获取请求类型
    * 
    * @param
    *   request - AuthorizationManagementRequest 授权管理请求
    * 
    * @return ?String 请求类型
    */
    public static func requestTypeFor(request: AuthorizationManagementRequest): ?String
}
```

### 15. AuthorizationService

#### 15.1 主要接口

```AuthorizationService
public class AuthorizationService {

    /*
    * 创建授权服务实例
    */
    public AuthorizationService()
    
    /*
    * 执行令牌请求
    *
    * @param - request 令牌请求
    * @param - callback 回调函数，处理令牌响应或授权异常
    *
    * @return - void
    */
    public func performTokenRequest(request: TokenRequest, callback: (?TokenResponse, ?AuthorizationException) -> Bool)
    
    /*
    * 执行令牌请求
    *
    * @param - request 令牌请求
    * @param - clientAuthentication 客户端认证信息
    * @param - callback 回调函数，处理令牌响应或授权异常
    *
    * @return - void
    */
    public func performTokenRequest(request: TokenRequest, clientAuthentication: ClientAuthentication, callback: (?TokenResponse, ?AuthorizationException) -> Bool)
    
    /*
    * 执行注册请求
    *
    * @param - request 注册请求
    * @param - clientName 客户端名称
    * @param - callback 回调函数，处理请求回调
    *
    * @return - void
    */
    public func performRegistrationRequest(request: RegistrationRequest, clientName: String, callback: (?RegistrationResponse, ?AuthorizationException) -> Unit): Unit
}
```

### 16. AuthUri

#### 16.1 主要接口

```AuthUri
public abstract class AuthUri {
    /*
    * 获取解码后的用户信息
    *
    * @return - String
    */
    public func getUserInfo(): String

    /*
    * 获取编码后的用户信息
    *
    * @return - String
    */
    public func getEncodedUserInfo(): String

    /*
    * 获取主机名
    *
    * @return - String
    */
    public func getHost(): String

    /*
    * 获取端口号
    *
    * @return - Int64
    */
    public func getPort(): Int64

    /*
    * 获取查询参数名称集合
    *
    * @return - TreeSet<String>
    *
    * 异常 - IllegalArgumentException 如果URI是不透明的
    */
    public func getQueryParameterNames(): TreeSet<String>

    /*
    * 根据键获取查询参数值列表
    *
    * @param - key 查询参数的键
    *
    * @return - ArrayList<String>
    *
    * 异常 - IllegalArgumentException 如果URI是不透明的
    * 异常 - NoneValueException 如果键为空
    */
    public func getQueryParameters(key: String): ArrayList<String>

    /*
    * 根据键获取查询参数值
    *
    * @param - key 查询参数的键
    *
    * @return - String
    *
    * 异常 - IllegalArgumentException 如果URI是不透明的
    * 异常 - NoneValueException 如果键为空
    */
    public func getQueryParameter(key: String): String
    
    /*
    * 获取URI的方案部分
    *
    * @return - String
    */
    public func getScheme(): String

    /*
    * 获取URI的方案特定部分（解码后）
    *
    * @return - String
    */
    public func getSchemeSpecificPart(): String

    /*
    * 获取URI的方案特定部分（编码后）
    *
    * @return - String
    */
    public func getEncodedSchemeSpecificPart(): String

    /*
    * 获取URI的权限部分（解码后）
    *
    * @return - String
    */
    public func getAuthority(): String

    /*
    * 获取URI的权限部分（编码后）
    *
    * @return - String
    */
    public func getEncodedAuthority(): String

    /*
    * 获取URI的路径部分（解码后）
    *
    * @return - String
    */
    public func getPath(): String

    /*
    * 获取URI的路径部分（编码后）
    *
    * @return - String
    */
    public func getEncodedPath(): String

    /*
    * 获取URI的查询部分（解码后）
    *
    * @return - String
    */
    public func getQuery(): String

    /*
    * 获取URI的查询部分（编码后）
    *
    * @return - String
    */
    public func getEncodedQuery(): String

    /*
    * 获取URI的片段部分（解码后）
    *
    * @return - String
    */
    public func getFragment(): String

    /*
    * 获取URI的片段部分（编码后）
    *
    * @return - String
    */
    public func getEncodedFragment(): String

    /*
    * 将URI转换为字符串表示
    *
    * @return - String
    */
    public func toString(): String

    /*
    * 创建URI构建器
    *
    * @return - Uri_Builder
    */
    public func buildUpon(): Uri_Builder

    /*
    * 从部分组件创建URI
    *
    * @param - scheme URI方案
    * @param - ssp 方案特定部分
    * @param - fragment 片段标识符
    *
    * @return - AuthUri
    *
    * 异常 - NoneValueException 如果scheme或ssp为空
    */
    public static func fromParts(scheme: String, ssp: String, fragment: String): AuthUri

    /*
    * 解析URI字符串
    *
    * @param - uriString 需要解析的URI字符串
    *
    * @return - AuthUri
    */
    public static func parse(uriString: String): AuthUri

    /*
    * 对字符串进行URL编码
    *
    * @param - s 需要编码的字符串
    *
    * @return - String
    */
    public static func encode(s: String): String

    /*
    * 对字符串进行URL编码，允许指定不需要编码的字符
    *
    * @param - s 需要编码的字符串
    * @param - allow 不需要编码的字符集合
    *
    * @return - String
    */
    public static func encode(s: String, allow: String): String

    /*
    * 对URL编码的字符串进行解码
    *
    * @param - s 需要解码的字符串
    *
    * @return - String
    */
    public static func decode(s: String): String

    /*
    * 对URL编码的字符串进行解码
    *
    * @param - s 需要解码的字符串
    * @param - convertPlus 是否将加号转换为空格
    * @param - throwOnFailure 解码失败时是否抛出异常
    *
    * @return - String
    */
    public static func decode(s: String, convertPlus: Bool, throwOnFailure: Bool): String
}

public class Uri_Builder {
    /*
    * 构造一个新的Uri_Builder实例
    */
    public Uri_Builder()

    /*
    * 设置URI的scheme部分
    *
    * @param - scheme URI的scheme
    *
    * @return - Uri_Builder
    */
    public func setScheme(scheme: String): Uri_Builder

    /*
    * 设置URI的authority部分（解码后的值）
    *
    * @param - authority URI的authority部分
    *
    * @return - Uri_Builder
    */
    public func decodedAuthority(authority: String): Uri_Builder

    /*
    * 设置URI的authority部分（编码后的值）
    *
    * @param - authority URI的authority部分
    *
    * @return - Uri_Builder
    */
    public func encodedAuthority(authority: String): Uri_Builder

    /*
    * 设置URI的path部分（解码后的值）
    *
    * @param - path URI的path部分
    *
    * @return - Uri_Builder
    */
    public func decodedPath(path: String): Uri_Builder

    /*
    * 设置URI的path部分（编码后的值）
    *
    * @param - path URI的path部分
    *
    * @return - Uri_Builder
    */
    public func encodedPath(path: String): Uri_Builder

    /*
    * 向URI的path部分追加一个解码后的路径段
    *
    * @param - newSegment 要追加的路径段
    *
    * @return - Uri_Builder
    */
    public func appendDecodedPath(newSegment: String): Uri_Builder

    /*
    * 向URI的path部分追加一个编码后的路径段
    *
    * @param - newSegment 要追加的路径段
    *
    * @return - Uri_Builder
    */
    public func appendEncodedPath(newSegment: String): Uri_Builder

    /*
    * 设置URI的query部分（解码后的值）
    *
    * @param - query URI的query部分
    *
    * @return - Uri_Builder
    */
    public func decodedQuery(query: String): Uri_Builder

    /*
    * 设置URI的query部分（编码后的值）
    *
    * @param - query URI的query部分
    *
    * @return - Uri_Builder
    */
    public func encodedQuery(query: String): Uri_Builder

    /*
    * 设置URI的fragment部分（解码后的值）
    *
    * @param - fragment URI的fragment部分
    *
    * @return - Uri_Builder
    */
    public func decodedFragment(fragment: String): Uri_Builder

    /*
    * 设置URI的fragment部分（编码后的值）
    *
    * @param - fragment URI的fragment部分
    *
    * @return - Uri_Builder
    */
    public func encodedFragment(fragment: String): Uri_Builder

    /*
    * 向URI的query部分追加一个参数
    *
    * @param - key 参数名
    * @param - value 参数值
    *
    * @return - Uri_Builder
    */
    public func appendQueryParameter(key: String, value: String): Uri_Builder

    /*
    * 清除URI的query部分
    *
    * @return - Uri_Builder
    */
    public func clearQuery(): Uri_Builder

    /*
    * 根据当前设置构建AuthUri实例
    *
    * @return - AuthUri
    *
    * 异常 - NoneValueException 如果是不透明URI但没有设置scheme
    */
    public func build(): AuthUri
}
```


### 17. 其他接口

#### 17.1 Pair

```Pair
public class Pair {
    /*
    * 创建键值对对象
    *
    * @param - key 键
    * @param - value 值
    */
    public init(key: String, value: String)
    
    /*
    * 获取键
    *
    * @return - String
    */
    public func getKey(): String
    
    /*
    * 获取值
    *
    * @return - String
    */
    public func getValue(): String
    
    /*
    * 比较两个Pair对象是否相等
    *
    * @param - that 另一个Pair对象
    *
    * @return - Bool
    */
    public operator func ==(that: Pair): Bool
}

```

#### 17.2 UriUtil

```UriUtil
public class UriUtil {
    /**
     * 解析URI字符串并返回AuthUri对象的可选值
     * 
     * @param uri 需要解析的URI字符串
     * @return 如果URI有效则返回包含AuthUri的Option对象，否则返回None
     */
    public static func parseUriIfAvailable(uri: String): Option<AuthUri> 

    /**
     * 如果参数不为空，则向URI构建器添加查询参数
     * 
     * @param builder URI构建器实例
     * @param paramName 查询参数名称
     * @param value 查询参数值
     * @return 更新后的URI构建器实例
     */
    public static func appendQueryParameterIfNotNull(builder: Uri_Builder, paramName: String, value: String): Uri_Builder 

    /**
     * 从AuthUri对象中获取指定名称的查询参数并解析为Int64类型
     * 
     * @param uri AuthUri对象
     * @param param 查询参数名称
     * @return 如果参数存在且能成功解析为Int64则返回包含该值的Option对象，否则返回None
     */
    public static func getInt64QueryParameter(uri: AuthUri, param: String): Option<Int64> 

    /**
     * 对参数映射进行URL编码
     * 
     * @param parameters 包含键值对参数的Map对象
     * @return URL编码后的字符串
     */
    public static func formUrlEncode(parameters: Map<String, String>): String 

    /**
     * 对单个值进行URL编码
     * 
     * @param value 需要编码的字符串值
     * @return URL编码后的字符串
     */
    public static func formUrlEncodeValue(value: String): String 
    
    /**
     * 对URL编码的字符串进行解码
     * 
     * @param encoded URL编码的字符串
     * @return 包含键值对的ArrayList对象
     */
    public static func formUrlDecode(encoded: String): ArrayList<Pair> 

    /**
     * 对URL编码的字符串进行解码并返回唯一键值映射
     * 
     * @param encoded URL编码的字符串
     * @return 包含唯一键值对的HashMap对象
     */
    public static func formUrlDecodeUnique(encoded: String): HashMap<String, String> 
}

```

#### 17.3 CodeVerifierUtil

```CodeVerifierUtil
public class CodeVerifierUtil {
    /*
    * 检查代码验证器
    *
    * @param - codeVerifier 代码验证器
    *
    * @return - Unit
    */
    public static func checkCodeVerifier(codeVerifier: String): Unit
    
    /*
    * 生成随机码验证器
    *
    * @return - String
    */
    public static func generateRandomCodeVerifier(): String
    
    /*
    * 生成随机代码验证器
    *
    * @param - entropySource 生成随机代码验证器的熵源
    * @param - entropyBytes 生成随机代码验证器的熵字节数
    * 
    * @return - String
    */
    public static func generateRandomCodeVerifier(entropySource: SecureRandom, entropyBytes: Int64): String
    
    /*
    * 尝试生成代码验证器
    *
    * @param - codeVerifier 代码验证器
    * 
    * @return - String
    */
    public static func deriveCodeVerifierChallenge(codeVerifier: String): String
    
    /*
    * 获取代码验证器尝试方法
    * 
    * @return - String
    */
    public static func getCodeVerifierChallengeMethod(): String
```

#### 17.4 AuthorizationException

```AuthorizationException
public class AuthorizationException {
    /*
    * 返回根据提供的错误字符串匹配异常类型
    *
    * @param - error 错误字符串
    *
    * @return - AuthorizationException
    */
    public static func byStringAuthorizationRequestErrors(error: String): AuthorizationException
    
    /*
    * 返回根据提供的错误字符串匹配异常类型
    *
    * @param - error 错误字符串
    *
    * @return - AuthorizationException
    */
    public static func byStringTokenRequestErrors(error: String): AuthorizationException

    
    /*
    * 返回根据提供的错误字符串匹配异常类型
    *
    * @param - error 错误字符串
    *
    * @return - AuthorizationException
    */
    public static func byStringRegistrationRequestErrors(error: String): AuthorizationException

    /*
    * 根据已有AuthorizationRequestErrors和TokenRequestErrors错误加上一部分信息创建新Exception
    *
    * @param - ex 错误字符串
    * @param - errorOverride 错误字符串
    * @param - errorDescriptionOverride 错误字符串
    * @param - errorUriOverride 错误字符串
    *
    * @return - AuthorizationException
    */
    public static func fromOAuthTemplate(ex: AuthorizationException, errorOverride: String, errorDescriptionOverride: String, errorUriOverride: Uri): AuthorizationException
    
    /*
    * 根据json字符串创建新的JsonException
    *
    * @param - json json字符串
    *
    * @return - JsonException
    */
    public static func fromJson(json: String): JsonException
    
    /*
    * 根据json数据创建新的JsonException
    *
    * @param - json json对象
    *
    * @return - JsonException
    */
    public static func fromJson(json: JsonObject): JsonException
    
    /*
    * tojson返回的值转化成字符串
    *
    * @return - String
    */
    public func toJsonString(): String
    
    /*
    * 返回json对象
    *
    * @return - JsonObject
    */
    public func toJson(): JsonObject
    
    /*
    * 将toJson生成的数据转换成Intent
    *
    * @return - JsonObject
    */
    public func toIntent(): Intent
    
    /*
    * 返回map映射的exception
    *
    * @param - exceptions exception的集合
    *
    * @return - Map<String, AuthorizationException>
    */
    public static func exceptionMapByString(exceptions: ArrayList<AuthorizationException>): Map<String, AuthorizationException>
    
    /*
    * 返回hashCode值
    *
    * @return - Int64
    */
    public func hashCode(): Int64
    
    /*
    * 返回toJsonString()方法修改后的字符串
    *
    * @return - String
    */
    public func toString(): String
    
}
```