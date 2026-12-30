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

@[params]
struct Cfg {
	k string = "mine"
}

fn draw(c Cfg) string {
	return c.k
}

fn use_draw() string {
	return draw()
}

struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v)
}

fn main() {
	b := m.Box{}
	println(b.v)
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
