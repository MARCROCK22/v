import m

struct Own[T] {
	v T
}

fn zero[T]() T {
	return T{}
}

fn zeroed[T]() T {
	return $zero(T)
}

fn main() {
	g := m.Gen[int]{}
	println("${g.box.s()} ${g.c} ${g.d}")
	h := m.make[f64]()
	println("${h.box.s()} ${h.c} ${h.d}")
	println(zero[m.Box]().s())
	println(zeroed[m.Box]().s())
	println(Own[m.Box]{}.v.s())
}
