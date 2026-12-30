import lib

struct Own {
	name string = 'm'
}

fn main() {
	println(Own{}.name + 'x')
	println(lib.f())
}
