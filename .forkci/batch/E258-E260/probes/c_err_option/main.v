fn text() ?string {
	return none
}

const x = text() or { 'err=${err}' }

fn main() {
	println(x)
}
