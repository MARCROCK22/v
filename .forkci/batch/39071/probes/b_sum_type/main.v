import lib

enum Mode {
	y
	on
}

fn main() {
	n := lib.Box{}.n
	if n is lib.Mode {
		println('lib.Mode ${int(n)}')
	}
}
