struct Box[T] {
mut:
	a T
pub mut:
	b T
__global:
	c T
}

fn (mut b Box[T]) set(value T) {
	b.a = value
	b.b = value
	b.c = value
}

fn f[T](value T) {
	mut b := Box[T]{}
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
