import show

struct Dot {
	x int
}

fn (d Dot) str() string {
	return 'main ${d.x}'
}

fn main() {
	println(show.own())
	println(show.text(Dot{6}))
	println(show.text(show.Point{7}))
}
