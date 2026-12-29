fn make[T](n int) fn (T) []T {
	f := fn [n] [T](x T) []T {
		return []T{len: n, init: x}
	}
	return f
}

fn direct[T](n int) fn (T) []T {
	return fn [n] [T](x T) []T {
		return []T{len: n, init: x}
	}
}

fn run[T](x T) {
	g := make[T](3)
	println(g(x))
	println(make[T](1)(x))
	h := direct[T](2)
	println(h(x))
	r := fn [T](x T) []T {
		return [x]
	}(x)
	println(r[0])
}

fn main() {
	run(1)
	run('s')
}
