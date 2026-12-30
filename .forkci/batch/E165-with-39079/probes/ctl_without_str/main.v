import show

type Id = int

struct Point {
	x int
}

enum Color {
	red
	blue
}

fn main() {
	println(show.text(Id(1)))
	println(show.text(Color.blue))
	println(show.text(7))
	println(show.text(true))
	println(show.list(Id(2)))
}
