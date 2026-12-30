struct Foo {
	a [5]i64
}

interface Shape {
	area() int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side
}

type Any = Foo | u8

enum Small as u8 {
	a
	b
}

fn arrays(mut a []int, mut f [3]u16, mut m map[string]int) {
	println(sizeof(a) == sizeof([]int))
	println(sizeof(f))
	println(sizeof(m) == sizeof(map[string]int))
}

fn shape(mut s Shape) {
	println(sizeof(s) == sizeof(Shape))
}

fn any(mut v Any) {
	println(sizeof(v) == sizeof(Any))
}

fn small(mut e Small) {
	println(sizeof(e))
}

fn main() {
	mut a := [1]
	mut f := [u16(1), 2, 3]!
	mut m := map[string]int{}
	arrays(mut a, mut f, mut m)
	mut s := Shape(Square{1})
	shape(mut s)
	mut v := Any(u8(1))
	any(mut v)
	mut e := Small.a
	small(mut e)
}
