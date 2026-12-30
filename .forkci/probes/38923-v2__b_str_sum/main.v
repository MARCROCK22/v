fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

fn (v V) str() string {
	return show(v.n)
}

type Val = V | string

fn main() {
	println(Val(V{1}))
}
