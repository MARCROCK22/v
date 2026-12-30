import config

struct Point {
	x int
}

struct Line {
	start Point
}

struct Box[T] {
	value T
}

enum Color {
	red
	green
}

type Shape = Line | Point

type Dot = Point

const point = Point{}
const line = Line{}
const names = ['a', 'b']
const size = 3

fn (p Point) handle(a int) {
	println(a + p.x)
}

fn consume(count int, name string) {
	println(count.str() + name)
}

fn show[T](x T) {
	value := Point{}
	println(value.x)
	$for item in value.values {
		println(item.name)
	}
	println(x)
}

fn main() {
	show(1)
	println(config.limits.low + size)
}
