fn f(o ?string) {
	if o != none {
		y := ?string(o)
		println(y or { '-' })
	}
}

fn main() {
	f('a')
}
