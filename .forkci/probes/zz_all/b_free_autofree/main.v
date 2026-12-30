fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v &V) free() {
	eprintln(show(v.n))
}

fn use() int {
	v := V{1}
	return v.n
}

fn main() {
	println(use())
}
