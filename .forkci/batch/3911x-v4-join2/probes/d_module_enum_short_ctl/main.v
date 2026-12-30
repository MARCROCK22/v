import lib

enum Mode {
	y
	on
}

struct Own {
	m lib.Mode = .on
}

fn main() {
	println(Own{}.m)
}
