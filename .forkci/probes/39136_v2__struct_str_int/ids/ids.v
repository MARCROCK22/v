module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub struct Box {
pub:
	id Id
}

pub fn box() Box {
	return Box{
		id: Id(8)
	}
}

pub fn show() {
	b := Box{
		id: Id(7)
	}
	println(b)
	println(b.str())
}
