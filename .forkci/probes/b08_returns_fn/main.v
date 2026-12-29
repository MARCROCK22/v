fn run[T](x T) {
	f := fn [T](x T) fn () []T {
		return fn [x] [T]() []T {
			return [x]
		}
	}
	g := f[T](x)
	println(g())
	println(f[T](x)())
	println(f(x)())
	h := fn [T](n int) fn (T) T {
		return fn [T](y T) T {
			return y
		}
	}
	println(h[T](1)(x))
}

fn main() {
	run(1)
	run('s')
}
