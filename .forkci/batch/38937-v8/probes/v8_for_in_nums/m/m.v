module m

pub const nums = [4, 5]

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		mut t := n
		for x in nums {
			t += x
		}
		return t
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		mut t := n
		for x in nums {
			t += x
		}
		return t
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		mut t := n
		for x in nums {
			t += x
		}
		return t
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		mut t := n
		for x in nums {
			t += x
		}
		return t
	}
}
