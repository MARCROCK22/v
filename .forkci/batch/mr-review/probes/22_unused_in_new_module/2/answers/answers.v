module answers

pub fn answer() int {
	return 42
}

pub struct Box[T] {
pub:
	value T
}

pub fn unused() (Box[int], int) {
	return Box[int]{1}, 2
}

fn hidden() !(Box[u8], int) {
	return Box[u8]{1}, 2
}
