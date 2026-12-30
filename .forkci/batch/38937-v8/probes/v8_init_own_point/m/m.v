module m

pub struct Point {
pub:
	x int = 3
}
pub const size = 3

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		return Point{
			x: size + n
		}.x
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		return Point{
			x: size + n
		}.x
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		return Point{
			x: size + n
		}.x
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		return Point{
			x: size + n
		}.x
	}
}
