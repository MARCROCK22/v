struct Point {
	x int
	y int
}

type Points = map[string]Point

const points = Points({
	'a': Point{1, 2}
})

const x = points['z'] or { Point{3, 4} }

fn main() {
	println(x.x + x.y)
}
