import lib

struct Own {
	name string = 'm'
}

fn main() {
	println(lib.f[Own]())
	println(lib.Own{}.name + 1)
}
