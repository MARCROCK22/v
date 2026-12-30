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

fn list() []string {
	return ["main"]
}

fn main() {
	println(m.Box{}.s())
	println([]m.Box{len: 1}[0].s())
	println(map[string]m.Box{}["x"].s())
}
