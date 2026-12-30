module m

fn first() int {
	return 3
}

pub struct Box {
pub:
	n int = first()
	f fn () int = fn () int {
		return first() + 1
	}
}
