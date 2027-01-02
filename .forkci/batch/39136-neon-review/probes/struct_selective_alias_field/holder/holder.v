module holder

import other { Id }

pub struct Wrap {
pub:
	id Id
}

pub fn run() {
	w := Wrap{
		id: Id(7)
	}
	println(w)
}
