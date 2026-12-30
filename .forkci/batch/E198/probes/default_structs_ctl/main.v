struct Point {
	x int
	y int = 3
}

struct Points {
	points  [2]Point = [2]Point{init: Point{x: 4}}
	counted [2]Point = [2]Point{init: Point{x: index + 5}}
}

fn main() {
	p := Points{}
	println(p.points[1].x)
	println(p.points[1].y)
	println(p.counted[0].x)
	println(p.counted[1].x)
	println(p.counted[1].y)
}
