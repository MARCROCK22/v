struct Keep {
mut:
	f  fn () []string = unsafe { nil }
	fs []fn () []string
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

fn returned(x string) fn () []string {
	f := fn [x] () []string {
		return [x, x]
	}
	return f
}

fn renamed(x string) fn () []string {
	f := fn [x] () []string {
		return [x, x]
	}
	g := f
	return g
}

fn in_struct(x string) Keep {
	f := fn [x] () []string {
		return [x, x]
	}
	return Keep{
		f: f
	}
}

fn in_field(mut k Keep, x string) {
	f := fn [x] () []string {
		return [x, x]
	}
	k.f = f
}

fn in_array(x string) []fn () []string {
	f := fn [x] () []string {
		return [x, x]
	}
	return [f]
}

fn appended(mut k Keep, x string) {
	f := fn [x] () []string {
		return [x, x]
	}
	k.fs << f
}

fn in_map(x string) map[string]fn () []string {
	f := fn [x] () []string {
		return [x, x]
	}
	mut m := map[string]fn () []string{}
	m['f'] = f
	return m
}

fn recaptured(x string) fn () []string {
	f := fn [x] () []string {
		return [x, x]
	}
	return fn [f] () []string {
		return f()
	}
}

fn optional(x string) ?fn () []string {
	f := fn [x] () []string {
		return [x, x]
	}
	return f
}

fn stored_by_call(mut k Keep, x string) {
	f := fn [x] () []string {
		return [x, x]
	}
	store(mut k, f)
}

fn store(mut k Keep, f fn () []string) {
	k.f = f
}

fn threaded(x string) thread []string {
	f := fn [x] () []string {
		churn()
		return [x, x]
	}
	return spawn f()
}

fn check(x string) {
	a := returned(x)
	b := renamed(x)
	c := in_struct(x)
	mut d := Keep{}
	in_field(mut d, x)
	e := in_array(x)
	mut f := Keep{}
	appended(mut f, x)
	g := in_map(x)
	h := recaptured(x)
	i := optional(x) or { return }
	mut j := Keep{}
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
	check('s')
}
