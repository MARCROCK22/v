fn text() ?string {
	return 'abc'
}

const x = text()

fn run() {
	if x != none {
		println(x.len)
		println(x + 'd')
	}
}

fn main() {
	run()
}
