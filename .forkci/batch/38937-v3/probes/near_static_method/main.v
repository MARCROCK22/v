import m

struct Circle {
	z string = 'mine'
}

fn (c Circle) area() int {
	return -1
}

enum Kind {
	b
	a
}

type Shape = string | Circle

type Num = string

interface HasArea {
	z string
}

const size = 'main'
const items = ['main']

fn twice(n int) int {
	return -n
}

fn find(n int) ?int {
	return -n
}

fn show(s Shape) string {
	return 'main'
}

fn same[T](x T) string {
	return 'main'
}

fn Circle.unit() Circle {
	return Circle{
		z: "unit"
	}
}

struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v.r)
}

fn main() {
	b := m.Box{}
	println(b.v.r)
	second()
	println(b.cb())
	println(Circle{}.z)
	println(int(Kind.b))
	println(size)
	println(items)
	println(twice(1))
	println(show(Circle{}))
	println(same(1))
}
