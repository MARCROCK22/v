pub enum Mode {
	off
	on = 4
}

pub struct Point {
pub:
	x int = 7
}

pub struct Pair {
pub:
	point Point = Point{
		x: 9
	}
	points []Point = [Point{
		x: 1
	}, Point{
		x: 2
	}]
}

pub struct Outer {
pub:
	pair Pair
}

pub struct Wrap {
	Pair
}

pub interface Get {
	get() int
}

pub fn (mode Mode) get() int {
	return int(mode)
}

pub fn (p Point) get() int {
	return p.x
}

fn pair() Pair {
	return Pair{}
}

fn outer() Outer {
	return Outer{}
}

fn wrap() Wrap {
	return Wrap{}
}

fn find_mode(n int) ?Mode {
	if n > 0 {
		return Mode.on
	}
	return none
}

pub enum Fail {
	a
	b = 3
}

pub fn (f Fail) msg() string {
	return 'fail'
}

pub fn (f Fail) code() int {
	return int(f)
}

const c_fail = Fail.b

pub fn fails() !int {
	return Fail.b
}

pub fn fails_const() !int {
	return c_fail
}

pub struct Box {
pub:
	k int
	v IError = c_fail
}

struct Mine {
	box Box
}

fn show(b Box) {
	println('${b.v.msg()} ${b.v.code()}')
}

fn main() {
	show(Box{})
	show(Mine{}.box)
	show(Box{ k: 1 })
}
