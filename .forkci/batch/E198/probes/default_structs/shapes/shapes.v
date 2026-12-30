module shapes

pub struct Point {
pub:
	x int
	y int = 3
}

pub struct Points {
pub:
	points  [2]Point = [2]Point{init: Point{x: 4}}
	counted [2]Point = [2]Point{init: Point{x: index + 5}}
}
