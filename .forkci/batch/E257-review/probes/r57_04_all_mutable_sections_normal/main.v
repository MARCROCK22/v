struct Box[T] {
mut:
	a T
pub mut:
	b T
__global:
	c T
}

fn (mut b Box[int]) set(value int) {
	b.a = value
	b.b = value
	b.c = value
}

fn f(value int) {
	mut b := Box[int]{}
	b.set(value)
	b.a = b.a
	b.b++
	b.c += value
	println(b.a)
	println(b.b)
	println(b.c)
}

fn main() {
	f(1)
}
