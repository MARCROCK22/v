module cache

pub const limit = 12
pub const list = [4, 5, 6]

pub struct Item {
pub:
	n int = 3
}

pub enum Kind {
	one
	two
}

pub fn Item.make(n int) Item {
	return Item{n}
}

pub fn clear(name string) int {
	return name.len
}

pub fn twice(name string) int {
	return name.len * 2
}

pub fn gen[T](x T) string {
	return 'gen ${x}'
}

pub fn res(s string) !int {
	if s == '' {
		return error('empty')
	}
	return s.len
}

pub fn vary(s ...string) int {
	return s.len
}

pub fn str() string {
	return 'module'
}

pub fn each(f fn (string) int) int {
	return f('abc')
}
