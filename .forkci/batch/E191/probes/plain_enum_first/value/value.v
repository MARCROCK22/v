module value

pub enum Color {
	green
	red
}

pub struct Box {
pub:
	v int
	n Color
}

pub fn get() Box {
	return Box{
		v: 6
		n: .red
	}
}
