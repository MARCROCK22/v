module m

const size = 3

pub struct Box {
pub:
	k int
	v int = match size {
		1...3 { 1 }
		else { 2 }
	}
}
