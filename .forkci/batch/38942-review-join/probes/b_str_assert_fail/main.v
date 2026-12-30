fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) str() string {
	return show(v.n)
}

fn (a V) == (b V) bool {
	return a.n == b.n
}

fn main() {
	assert V{1} == V{1}
	println('ok')
}
