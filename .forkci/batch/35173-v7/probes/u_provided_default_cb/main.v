fn C.no_such_function() int
struct Hold {
	cb fn () int = fn () int { return C.no_such_function() }
}
fn main() {
	println(Hold{cb: fn () int { return 2 }}.cb())
}
