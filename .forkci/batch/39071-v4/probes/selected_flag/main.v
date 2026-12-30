import lib

@[flag]
enum Perm {
	write
	read
}

fn main() {
	println(lib.f())
}
