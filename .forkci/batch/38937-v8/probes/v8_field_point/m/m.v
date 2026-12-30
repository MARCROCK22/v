module m

pub struct Point {
pub:
	x int = 3
}

pub const point = Point{}

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		return point.x + n
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		return point.x + n
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		return point.x + n
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		return point.x + n
	}
}
