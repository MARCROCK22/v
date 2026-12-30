fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	println(t.wait())
	last := x
	g := fn [last] [T](x T) []T {
		return [x, last]
	}
	u := spawn g(x)
	println(u.wait())
	w := spawn fn [last] [T](x T) []T {
		return [x, last, x]
	}(x)
	println(w.wait())
	println(f == unsafe { nil })
	if f != unsafe { nil } {
		println('set')
	}
	println(voidptr(f) != unsafe { nil })
}

fn main() {
	run(1)
	run('s')
}
