struct Point {
mut:
	x int
}

type Place = Point

struct Box[T] {
mut:
	value T
	place Place
}

type IntBox = Box[int]

fn f[T](value T) {
	mut place := Place{}
	place.x = 2
	mut b := IntBox{}
	b.value = 3
	b.place.x = 4
	mut c := Box[T]{}
	c.value = value
	c.place = place
	c.place.x++
	println(place.x)
	println(b.value + b.place.x)
	println(c.value)
	println(c.place.x)
}

fn main() {
	f(1)
}
