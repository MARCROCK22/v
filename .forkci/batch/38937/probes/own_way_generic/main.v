module main

const size = 3

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub mut:
	k int
	a [2]int = [2]int{init: size}
	b []int  = [1, 2].map(it + size)
	c int    = twice(size)
	d int    = size
}

pub fn (b Box) s() string {
	return '${b.k} ${b.a} ${b.b} ${b.c} ${b.d}'
}

pub struct Gen[T] {
pub:
	v T
	box Box
	c []T = [T(1), T(2)].map(it + T(1))
	d [2]T = [2]T{init: T(4)}
}

pub fn make[T]() Gen[T] {
	return Gen[T]{}
}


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
	g := Gen[int]{}
	println("${g.box.s()} ${g.c} ${g.d}")
	h := make[f64]()
	println("${h.box.s()} ${h.c} ${h.d}")
	println(zero[Box]().s())
	println(zeroed[Box]().s())
	println(Own[Box]{}.v.s())
}
