import lib

struct Own {
	n int
}

fn Own.new() Own {
	return Own{1}
}

fn main() {
	println(lib.Box{}.o.n)
	println(Own.new().n)
}
