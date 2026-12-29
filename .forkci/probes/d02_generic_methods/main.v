struct Box[T] {
	v T
}

fn (b Box[T]) twice() []T {
	f := fn [T](x T) []T {
		return [x, x]
	}
	return f[T](b.v)
}

fn (b Box[T]) with[U](u U) map[string]U {
	f := fn [b] [U](u U) map[string]U {
		return {
			'${b.v}': u
		}
	}
	return f[U](u)
}

struct Plain {}

fn (p Plain) run[T](x T) []T {
	f := fn [T](x T) []T {
		return [x]
	}
	return f[T](x)
}


fn main() {
	b := Box[int]{1}
	println(b.twice())
	println(b.with('z'))
	println(b.with(5))
	c := Box[string]{'s'}
	println(c.twice())
	println(c.with(true))
	println(Plain{}.run(3))
	println(Plain{}.run('p'))
}
