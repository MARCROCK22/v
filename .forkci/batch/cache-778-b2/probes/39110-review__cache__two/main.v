import lib

struct Own {
	name int = 5
}

fn main() {
	println(Own{}.name + 1)
	println(lib.Own{}.name + 'x')
	println(lib.f())
}
