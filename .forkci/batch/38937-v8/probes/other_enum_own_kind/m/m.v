module m

pub enum Kind {
	a
	b = 5
}

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		return int(Kind.b)
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		return int(Kind.b)
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		return int(Kind.b)
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		return int(Kind.b)
	}
}
