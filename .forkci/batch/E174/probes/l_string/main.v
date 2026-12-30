fn text() ?string {
	return 'abc'
}

fn run(x ?string) {
	if x != none {
		println(x.len)
		println(x + 'd')
	}
}

fn main() {
	run(text())
}
