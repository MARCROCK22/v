import lib

@[flag]
enum Mode {
	on
	slow
	off
}

fn main() {
	println(lib.Box[int]{}.n)
}
