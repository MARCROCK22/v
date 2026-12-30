module m

pub const size = 3

pub struct Box1 {
pub:
	v fn (int) []int = fn (n int) []int {
		mut l := [n]
		l << size
		return l
	}
}

pub struct Box2 {
pub:
	v fn (int) []int = fn (n int) []int {
		mut l := [n]
		l << size
		return l
	}
}

pub struct Box3 {
pub:
	v fn (int) []int = fn (n int) []int {
		mut l := [n]
		l << size
		return l
	}
}

pub struct Box4 {
pub:
	v fn (int) []int = fn (n int) []int {
		mut l := [n]
		l << size
		return l
	}
}
