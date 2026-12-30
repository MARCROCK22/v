fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	if true {
		v := fn [T](n T) T {
			return n
		}
		println(v(x))
	}
	g := fn [T](v T) T {
		return id(v)
	}
	println(g(x))
	for v in [x] {
		println(id(v))
	}
	if v := maybe(x) {
		println(id(v))
	}
	xs := [x].map(fn [T](v T) T {
		return id(v)
	})
	println(xs)
}

fn maybe[T](x T) ?T {
	return x
}

fn main() {
	run(1)
	run('s')
}
