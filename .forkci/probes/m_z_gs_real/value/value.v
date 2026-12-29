module value

pub struct Value {
pub mut:
	n int = 7
	s string
}

pub enum Kind {
	a
	b
}

pub interface Face {
	n int
}

pub type Nums = []int
pub type Table = map[string]int
pub type Ali = Value
pub type Real = int | string

pub struct Box[T] {
pub mut:
	v T
	k int = 9
}

pub struct Holder {
pub:
	x Value = Value{}
}
