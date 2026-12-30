module shapes

const size = 3
const name = 'x'
const flag = false
const nums = [4, 5]
const table = {
	'a': 1
}
const maker = Maker{}

pub interface HasArea {
	area() int
}

pub struct Pen {
pub:
	r int = 7
}

pub fn (p Pen) area() int {
	return p.r
}

pub type Look = Pen | int

pub struct Maker {
pub:
	n int = 7
}

fn Maker.new(n int) Maker {
	return Maker{
		n: n
	}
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

fn measure(h HasArea) int {
	return h.area()
}

fn or_zero(n ?int) int {
	return n or { 0 }
}

fn apply(n int, f fn (int) int) int {
	return f(n)
}

@[params]
struct Opts {
	n int = 4
}

fn with(o Opts) int {
	return o.n
}

const default_width = 640

pub struct Circle {
pub:
	v []int = [1, 2].map(it + size)
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Config {
pub:
	n int = 1
}

pub struct Item {
pub mut:
	call fn (int) int = fn (n int) int {
		return n + size
	}
	width int = default_width
	half  int = default_width / 2
	a     &Config = &Config{
		n: twice(default_width)
	}
	b     ?Config = Config{
		n: default_width
	}
}

pub struct Outer {
pub:
	item Item
}
