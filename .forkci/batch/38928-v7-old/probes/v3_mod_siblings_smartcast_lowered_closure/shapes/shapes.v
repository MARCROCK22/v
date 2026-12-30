module shapes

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

pub struct Circle {
pub:
	v fn (int) int = fn (n int) int {
		return n + size
	}
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Config {
pub:
	n int = 11
}

pub enum Mode {
	off
	on = 4
}

const limit = 12

fn compute() int {
	return 13
}

pub struct Wide {
pub:
	n     int
	shape Shape = Shape{}
	a     &Config = &Config{}
	b     Config = Config{}
	c     []Config = [Config{}]
	d     Mode = .on
	e     []Mode = [.on, .off]
	f     int = limit
	g     int = compute()
	h     int = limit * 2
	i     ?Config = Config{}
	j     map[string]Config = {'k': Config{}}
	k     [2]int = [limit, 1]!
	l     voidptr = unsafe { nil }
	m     int = int(Mode.on)
}
