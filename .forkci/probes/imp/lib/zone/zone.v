module zone

pub struct Shared {
pub mut:
	label string
	id    int
	next  ?int
}

pub fn (s Shared) str() string {
	return '${s.label}#${s.id}'
}

pub fn (s Shared) read_zone() string {
	return s.label
}

pub enum Mode {
	off
	slow
	fast
}

@[flag]
pub enum Bits {
	a
	b
	c
}

pub interface Reader {
	read_zone() string
}

pub type Num = string

pub type Either = Shared | int

pub type Handler = fn (s Shared) string

pub struct Box[T] {
pub mut:
	label string
	item  T
}

pub fn number() int {
	return 2
}

pub const origin = Shared{
	label: 'origin'
	id:    1
}
