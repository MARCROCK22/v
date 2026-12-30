module shapes

pub const limit = 8

pub enum Level {
	low  = 30
	high = 50
}

pub type Number = f64

pub type Either = Shared | f64

pub interface Named {
	area() f64
}

pub struct Shared {
pub mut:
	total f64
}

pub fn (s Shared) text() string {
	return 'shapes ${s.total}'
}

pub struct Box[T] {
pub mut:
	other []T
}

pub fn count() int {
	return 1
}

pub struct Conf {
pub mut:
	other string = make()
}

pub fn make() string {
	return "shapes"
}
