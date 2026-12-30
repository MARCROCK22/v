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

struct Inner {
	a string = "mine"
}

fn use_inner() string {
	return Inner{}.a
}

fn main() {
	g := m.Gen[string]{}
	println("${g.inner.a} ${g.inner.c.r} ${g.other.a} ${g.l} ${g.c.r}")
	println(Circle{}.z)
	println(int(Kind.b))
	println(size)
	println(items)
	println(twice(1))
	println(show(Circle{}))
	println(same(1))
}
