module m

fn first() int {
	return 3
}

pub struct Box {
pub:
	n int = first()
}

pub fn make() int {
	first := fn () int {
		return 99
	}
	return Box{}.n * 100 + first()
}
