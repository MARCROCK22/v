import lib

enum Mode {
	y
	on
}

fn main() {
	f := fn () string {
		b := []lib.Box{len: 1}
		return '${b[0].m} ${b[0].n}'
	}
	println(f())
}
