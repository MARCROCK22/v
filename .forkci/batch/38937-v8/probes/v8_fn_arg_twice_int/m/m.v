module m

pub fn twice(n int) int {
	return n * 2
}

pub fn apply(f fn (int) int, n int) int {
	return f(n)
}

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		return apply(twice, n)
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		return apply(twice, n)
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		return apply(twice, n)
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		return apply(twice, n)
	}
}
