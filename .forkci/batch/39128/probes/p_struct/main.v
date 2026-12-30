import lib

struct Own {
	n int
}

pub fn Own.new() Own {
	return Own{1}
}

fn main() {
	println(lib.f[Own]().n)
	println(lib.f[lib.Own]().n)
}
