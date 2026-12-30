module zone

pub const limit = 5
pub const names = ['x', 'y']
pub const table = {
	'a': 1
}

pub enum Mode {
	off
	slow
	fast
}

pub struct Shared {
pub mut:
	label string
	id    int
}

pub fn Shared.new(id int) Shared {
	return Shared{'n', id}
}

pub fn (s Shared) show() string {
	return 'low${s.id}'
}

pub interface Shower {
	show() string
}

pub type Any = Shared | int

pub type Callback = fn (int) int

pub struct Box[T] {
pub mut:
	item T
	n    int = 10
}

pub fn (b Box[T]) size() int {
	return b.n
}

pub fn make(id int) Shared {
	return Shared{'m', id}
}

pub fn apply(cb Callback, n int) int {
	return cb(n)
}

pub fn describe[T]() string {
	mut s := ''
	$for f in T.fields {
		s += f.name + ','
	}
	$if T is Shared {
		s += 'low'
	}
	return s
}
