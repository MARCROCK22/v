module geo

pub struct Point {
pub:
	x int
	y int
}

pub fn (a Point) == (b Point) bool {
	return a.x == b.x
}

pub const list = [Point{1, 5}, Point{2, 6}]
pub const found = Point{1, 0} in list
pub const name = if Point{1, 0} == list[0] { 'same' } else { 'different' }
pub const size = match list.len {
	2 { 'two' }
	else { 'other' }
}
