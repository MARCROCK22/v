import lib

struct Own {
	n int
}

fn Own.new() Own {
	return Own{1}
}

fn main() {
	println(lib.f())
	println(Own.new().n)
}
