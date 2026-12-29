fn C.no_such_function() int
struct Command {}
fn (c Command) run() string { return C.no_such_function().str() }
fn never() {
	$for m in Command.methods { println(Command{}.$m()) }
}
fn main() {
	println('ok')
}
