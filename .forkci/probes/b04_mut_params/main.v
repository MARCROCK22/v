struct Box[T] {
mut:
	v T
}

fn run[T](x T, y T) {
	add := fn [T](mut xs []T, x T) []T {
		xs << x
		return xs
	}
	mut a := []T{}
	println(add[T](mut a, x))
	println(add(mut a, y))
	println(a)
	set := fn [T](mut b Box[T], x T) T {
		b.v = x
		return b.v
	}
	mut b := Box[T]{
		v: x
	}
	println(set[T](mut b, y))
	println(b.v)
	last := x
	cap := fn [last] [T](mut xs []T) int {
		xs << last
		return xs.len
	}
	println(cap[T](mut a))
	println(a)
}

fn main() {
	run(1, 2)
	run('a', 'b')
}
