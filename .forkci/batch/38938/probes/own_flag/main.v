const bit = 3

@[flag]
enum Perm {
	a
	b = bit
	c
}

fn main() {
	println(int(Perm.a))
	println(int(Perm.b))
	println(int(Perm.c))
	println(Perm.a | .b)
	x := Perm.b | .c
	println(x.has(.b))
	println(x.has(.a))
}
