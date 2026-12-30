struct Table[T] {
mut:
	by map[string]T
	n  int
}

struct Outer[T] {
	inner Table[T]
}

fn main() {
	numbers := {
		'a': 3
	}
	o := Outer[int]{
		inner: Table[int]{
			by: numbers
		}
	}
	println(o.inner.by['a'])
}
