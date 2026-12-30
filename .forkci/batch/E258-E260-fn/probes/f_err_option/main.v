fn text() ?string {
	return none
}

fn main() {
	x := text() or { 'err=${err}' }
	println(x)
}
