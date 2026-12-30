fn C.no_such_function() int
struct Hold {
	cb fn () int = fn () int { return C.no_such_function() }
}
fn never() { println(Hold{}.cb()) }
fn main() {
	println('ok')
}
