const double = twice
const size = 3

enum Kind {
	a
	b = 5
}

struct Maker {
	n int = 7
}

fn (m Maker) make(k int) int {
	return m.n + k
}

fn twice(n int) int {
	return n * 2
}

fn find(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn same[T](x T) T {
	return x
}

fn apply(n int, f fn (int) int) int {
	return f(n)
}

fn count(s Shape) int {
	return if s is Square { 1 } else { 2 }
}

fn sum(n ...int) int {
	mut t := 0
	for x in n {
		t += x
	}
	return t
}

@[params]
struct Opts {
	n int = 4
}

fn with(o Opts) int {
	return o.n
}

fn six() int {
	return 6
}

pub type Num = int

fn (a Num) + (b Num) Num {
	return Num(int(a) * 10 + int(b))
}

const one = Num(1)

pub type Dur = i64

const second = Dur(1000)

const nums = [4]

const table = {
	'a': 1
}

@[params]
struct Wants {
	v []int = [1].map(it + size)
}

fn wants(w Wants) int {
	return w.v.len + w.v[0]
}

struct Part2 {
	v []int = [1].map(it + size)
}

fn fails() !int {
	return error('no')
}

fn only_here() int {
	return 8
}

pub struct Square {}

pub struct Style {
pub:
	v int = only_here()
}

pub type Look = Style | int

pub struct Circle {
pub:
	look Look
}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	n int
	shape Shape = Shape{}
}

fn main() {
	s := Item{}.shape
	if s is Circle {
		l := s.look
		if l is Style {
			println(l.v)
		}
	}
}
