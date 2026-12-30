module m

pub const size = 3

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		mut t := n
		for i in 0 .. size {
			t += i
		}
		return t
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		mut t := n
		for i in 0 .. size {
			t += i
		}
		return t
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		mut t := n
		for i in 0 .. size {
			t += i
		}
		return t
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		mut t := n
		for i in 0 .. size {
			t += i
		}
		return t
	}
}
