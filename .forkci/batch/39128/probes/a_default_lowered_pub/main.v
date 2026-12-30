import lib

struct Own {
	n int
}

pub fn Own.new() Own {
	return Own{1}
}

fn main() {
	b := lib.Box{}
	println(b.o.n)
	println(b.cb())
	println(Own.new().n)
}
