package appauth

extend<T> Option<T> {
    operator func ()(): T {
        this.getOrThrow()
    }
}
