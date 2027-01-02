module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub struct Holder[T] {
pub:
	val T
	id  Id
}
