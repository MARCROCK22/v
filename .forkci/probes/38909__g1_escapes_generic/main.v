struct Keep[T] {
mut:
	f  fn () []T = unsafe { nil }
	fs []fn () []T
}

fn churn() int {
	mut n := 0
	for i in 0 .. 2000 {
		k := i
		c := fn [k] (x int) int {
			return x + k
		}
		s := [i, i, i, i]
		n += c(1) + s.len
	}
	return n
}

fn returned[T](x T) fn () []T {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	return f
}

fn renamed[T](x T) fn () []T {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	g := f
	return g
}

fn in_struct[T](x T) Keep[T] {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	return Keep[T]{
		f: f
	}
}

fn in_field[T](mut k Keep[T], x T) {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	k.f = f
}

fn in_array[T](x T) []fn () []T {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	return [f]
}

fn appended[T](mut k Keep[T], x T) {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	k.fs << f
}

fn in_map[T](x T) map[string]fn () []T {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	mut m := map[string]fn () []T{}
	m['f'] = f
	return m
}

fn recaptured[T](x T) fn () []T {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	return fn [f] [T]() []T {
		return f()
	}
}

fn optional[T](x T) ?fn () []T {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	return f
}

fn stored_by_call[T](mut k Keep[T], x T) {
	f := fn [x] [T]() []T {
		return [x, x]
	}
	store(mut k, f)
}

fn store[T](mut k Keep[T], f fn () []T) {
	k.f = f
}

fn threaded[T](x T) thread []T {
	f := fn [x] [T]() []T {
		churn()
		return [x, x]
	}
	return spawn f()
}

fn check[T](x T) {
	a := returned(x)
	b := renamed(x)
	c := in_struct(x)
	mut d := Keep[T]{}
	in_field(mut d, x)
	e := in_array(x)
	mut f := Keep[T]{}
	appended(mut f, x)
	g := in_map(x)
	h := recaptured(x)
	i := optional(x) or { return }
	mut j := Keep[T]{}
	stored_by_call(mut j, x)
	k := threaded(x)
	churn()
	println(a())
	println(b())
	println(c.f())
	println(d.f())
	println(e[0]())
	println(f.fs[0]())
	gf := g['f'] or { return }
	println(gf())
	println(h())
	println(i())
	println(j.f())
	println(k.wait())
}

fn main() {
	check(7)
	check('s')
}
