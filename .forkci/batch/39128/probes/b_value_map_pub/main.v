import lib

struct Own {
	n int
}

pub fn Own.make(s string) Own {
	return Own{s.len}
}

fn main() {
	println(lib.f())
	println(Own.make('x').n)
}
