fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) [] (i int) string {
	return show(v.n + i)
}

fn main() {
	println(V{1}[0])
}
