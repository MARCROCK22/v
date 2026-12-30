module m

pub struct Point {
pub:
	x int = 3
}

pub const point = Point{}

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		return point.x + n
	}
}
