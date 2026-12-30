fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) str() string {
	return show(v.n)
}

fn get() ?V {
	return V{1}
}

fn main() {
	println(get())
}
