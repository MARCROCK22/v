struct Holder[T] {
	value T
}

fn (h Holder[T]) own[T]() T {
	return h.value
}

fn (h Holder[T]) pair[T, U](u U) string {
	return '${h.value} ${u} ${T.name},${U.name}'
}

struct Outer[T] {
	Holder[T]
}

struct Rev[A, B] {
	Holder[B]
	a A
}

fn main() {
	o := Outer[int]{
		value: 3
	}
	println(o.own())
	println(o.own[int]())
	println(o.pair('x'))
	println(o.pair[int, string]('x'))
	r := Rev[string, int]{
		value: 4
	}
	println(r.own())
	println(r.own[int]())
	println(r.pair('x'))
	println(r.pair[int, string]('x'))
}
