import lib
import value

@[flag]
enum Perm {
	write
	read
}

fn main() {
	println(lib.f(Perm.read, Perm.write))
	println(int(lib.keep(value.Perm.write)))
}
