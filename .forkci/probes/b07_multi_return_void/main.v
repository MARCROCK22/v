fn run[T](x T) {
	two := fn [T](x T) (T, []T) {
		return x, [x]
	}
	a, b := two[T](x)
	println(a)
	println(b)
	show := fn [T](x T) {
		println(x)
	}
	show[T](x)
	show(x)
	maybe := fn [T](x T, ok bool) ! {
		if !ok {
			return error('no')
		}
		println(x)
	}
	maybe[T](x, true) or { println(err) }
	maybe[T](x, false) or { println(err) }
	empty := fn [T](_ T) []T {
		return []
	}
	println(empty[T](x))
}

fn main() {
	run(1)
	run('s')
}
