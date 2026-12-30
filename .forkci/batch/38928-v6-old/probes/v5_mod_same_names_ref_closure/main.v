import shapes

struct Circle {
	z string = 'mine'
}

type Shape = string | Circle

const size = 90

fn twice(n int) string {
	return 'mine'
}

fn use() string {
	s := Shape(Circle{})
	return '${twice(size)} ${s is Circle} ${Shape{} is string}'
}

fn main() {
	s := *shapes.Item{}.shape
	if s is shapes.Circle {
		println(s.v())
	}
	println(use())
}
