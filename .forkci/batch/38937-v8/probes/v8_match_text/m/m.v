module m

pub const size = 3

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		return match size {
			3 { n }
			else { 0 }
		}
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		return match size {
			3 { n }
			else { 0 }
		}
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		return match size {
			3 { n }
			else { 0 }
		}
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		return match size {
			3 { n }
			else { 0 }
		}
	}
}
