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

pub fn run() {
	h := Holder[int]{
		val: 1
		id:  Id(7)
	}
	println(h)
}
