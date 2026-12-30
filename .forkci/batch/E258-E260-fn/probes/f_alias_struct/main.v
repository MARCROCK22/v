struct Point {
	x int
	y int
}

type Points = map[string]Point

const points = Points({
	'a': Point{1, 2}
})

fn main() {
	x := points['z'] or { Point{3, 4} }
	println(x.x + x.y)
}
