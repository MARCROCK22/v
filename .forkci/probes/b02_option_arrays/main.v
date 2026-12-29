fn run[T](x T, ok bool) {
	f := fn [T](x T, ok bool) ?[]T {
		return if ok { [x] } else { none }
	}
	if v := f[T](x, ok) {
		println(v[0])
	} else {
		println('none')
	}
	g := fn [T](x T, ok bool) ?[3]T {
		if ok {
			return [x, x, x]!
		}
		return none
	}
	w := g[T](x, ok) or { return }
	println(w[2])
	println(w.len)
}

fn main() {
	run(1, true)
	run('s', true)
	run('s', false)
}
