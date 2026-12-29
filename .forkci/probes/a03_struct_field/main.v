struct Holder[T] {
mut:
	f fn (T) []T = unsafe { nil }
}

fn run[T](x T) {
	mut h := Holder[T]{
		f: fn [T](x T) []T {
			return [x, x]
		}
	}
	println(h.f(x))
	g := h.f
	println(g(x))
	h.f = fn [T](x T) []T {
		return [x]
	}
	println(h.f(x))
	pair := fn [T](x T) []T {
		return [x, x, x]
	}
	h2 := Holder[T]{
		f: pair
	}
	println(h2.f(x))
	h.f = pair
	println(h.f(x))
}

fn main() {
	run(1)
	run('s')
}
