struct Point {
	x int
}

fn show(mut p Point, mut l []int) {
	points := [p]!
	println(points[0].x)
	println([l]!)
	for q in [p, Point{5}] {
		println(q.x)
	}
	println([][]int{len: 2, init: l})
}

fn main() {
	mut p := Point{3}
	mut l := [1, 2]
	show(mut p, mut l)
}
