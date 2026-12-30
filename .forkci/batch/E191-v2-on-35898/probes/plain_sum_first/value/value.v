module value

pub type Num = int | string

pub struct Box {
pub:
	v int
	n Num
}

pub fn get() Box {
	return Box{
		v: 6
		n: 'text'
	}
}
