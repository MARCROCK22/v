fn text() ?string {
	return 'abc'
}

fn run(name ?string) {
	if name != none && name.len == 3 && name != 'x' {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run(text())
}
