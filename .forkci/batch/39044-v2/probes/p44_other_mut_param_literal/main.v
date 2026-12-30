struct Point {
	x int
}

fn show(mut p Point, mut a []int) {
	println([p].reverse()[0].x)
	println([a].reverse())
	println([a].clone())
}

fn main() {
	mut p := Point{3}
	mut a := [1, 2]
	show(mut p, mut a)
}
