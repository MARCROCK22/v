fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct O {
	v V
	s string
}

fn (v &V) free() {
	eprintln(show(v.n))
}

fn use() int {
	o := O{V{1}, 'a' + 'b'}
	return o.v.n
}

fn main() {
	println(use())
}
