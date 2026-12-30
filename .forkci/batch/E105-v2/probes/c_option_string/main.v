fn text() ?string {
	return 'abc'
}

const name = text()

fn run() {
	if name != none && name.len == 3 && name != 'x' {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run()
}
