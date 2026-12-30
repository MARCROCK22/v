module m

import dep


pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		f := dep.twice
		return f(n)
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		f := dep.twice
		return f(n)
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		f := dep.twice
		return f(n)
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		f := dep.twice
		return f(n)
	}
}
