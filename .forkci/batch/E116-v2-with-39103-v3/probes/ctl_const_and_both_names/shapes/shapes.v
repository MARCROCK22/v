@[generated]
module shapes

pub const width = 3

pub struct Box {
pub:
	row [width]int
}

pub fn boxes() [width]Box {
	return [width]Box{}
}
