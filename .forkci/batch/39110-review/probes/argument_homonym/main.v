import lib

struct Own {
	name int = 5
}

fn main() {
	println(lib.f[Own]())
	println(lib.Own{}.name + 'x')
}
