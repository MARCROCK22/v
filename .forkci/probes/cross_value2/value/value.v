module value

pub struct Value {
pub mut:
	n int = 7
	s string
}

pub fn (v Value) get() int { return v.n }

pub fn (mut v Value) bump() int {
	v.n++
	return v.n
}

pub fn Value.make() Value { return Value{} }

pub enum Kind {
	a = 3
	b
}

pub interface Face { n int }

pub type Nums = []int
pub type Table = map[string]int
pub type Fix = [2]int
pub type Ali = Value
pub type Real = int | string
pub type RealAli = Real
pub type BoxInt = Box[int]

pub struct Box[T] {
pub mut:
	v T
	k int = 9
}

@[params]
pub struct Opts {
pub:
	x int = 4
	v Value
}

pub fn opts(o Opts) int { return o.x * 10 + o.v.n }

pub fn name(r Real) string {
	return match r {
		int { 'int' }
		string { 'string' }
	}
}
