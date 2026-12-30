module m

pub fn twice(n int) int {
	return n * 2
}

pub struct Box1 {
pub:
	v fn (int) []int = fn (n int) []int {
		return [n].map(twice)
	}
}

pub struct Box2 {
pub:
	v fn (int) []int = fn (n int) []int {
		return [n].map(twice)
	}
}

pub struct Box3 {
pub:
	v fn (int) []int = fn (n int) []int {
		return [n].map(twice)
	}
}

pub struct Box4 {
pub:
	v fn (int) []int = fn (n int) []int {
		return [n].map(twice)
	}
}
