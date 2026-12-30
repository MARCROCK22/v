import lib

struct Own {
	n int
}

fn Own.new() Own {
	return Own{1}
}

fn main() {
	println(lib.Own{}.twin().n)
	println(Own.new().n)
}
