module lib

pub fn used() int {
	return 1
}

pub enum Color {
	red
	green
}

pub struct Thing {
pub:
	n int
}

pub type Num = Thing | f64 | int
pub type Name = string
pub type Cb = fn (int) (int, string)

pub fn f1() ([3]int, int) {
	return [1, 2, 3]!, 1
}

pub fn f2() (map[string][]Thing, i8) {
	return map[string][]Thing{}, 1
}

pub fn f3(cb Cb) (Cb, int) {
	return cb, 1
}

pub fn f4() (Color, Num) {
	return Color.red, Num(1)
}

pub fn f5(t &Thing) (&Thing, u8) {
	return t, 1
}

pub fn f6() (Name, Name) {
	return Name('a'), Name('b')
}

pub fn f7() ([]?Thing, [2]Thing) {
	return []?Thing{}, [Thing{}, Thing{}]!
}
