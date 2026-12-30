module shapes

pub const bound = 8

pub enum Grade {
	low  = 30
	high = 50
}

pub type Real = f64

pub type Mixed = Area | f64

pub interface Sized {
	area() f64
}

pub struct Area {
pub mut:
	total f64
}

pub fn (s Area) text() string {
	return 'shapes ${s.total}'
}

pub struct Crate[T] {
pub mut:
	other []T
}

pub fn count() int {
	return 1
}

pub struct Setup {
pub mut:
	other string = build()
}

pub fn build() string {
	return "shapes"
}
