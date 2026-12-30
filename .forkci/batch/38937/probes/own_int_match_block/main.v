module main

pub struct Circle {
pub mut:
	r int = 7
}

pub fn (c Circle) area() int {
	return c.r * c.r
}

pub fn (c Circle) + (o Circle) Circle {
	return Circle{
		r: c.r + o.r
	}
}

pub fn Circle.unit() Circle {
	return Circle{
		r: 1
	}
}

pub struct Square {
pub:
	side int = 2
}

pub type Shape = Circle | Square

pub interface HasArea {
	area() int
}

fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

fn get(n int) !int {
	return if n > 0 { n } else { error("bad") }
}

pub enum Kind {
	a
	b
}

@[params]
pub struct Opt {
pub:
	a int
	b int = 1
}

struct Outer {
	circle Circle
}

struct Emb {
	Circle
}

const size = 3
const name = 'n'
const nums = [8, 9]
const kind = Kind.b
const shape = Shape(Circle{})
const circle = Circle{
	r: 4
}
const outer = Outer{}
const emb = Emb{}
const double = twice
const table = {
	'a': 1
}

fn twice(n int) int {
	return n * 2
}

fn same[T](x T) T {
	return x
}

fn sum(n ...int) int {
	mut s := 0
	for x in n {
		s += x
	}
	return s
}

fn opt(o Opt) int {
	return o.b
}

fn code(k Kind) int {
	return int(k)
}

fn side(s Shape) int {
	return if s is Square { s.side } else { 0 }
}

fn area(h HasArea) int {
	return h.area()
}

fn deref(c &Circle) int {
	return c.r
}

fn apply(f fn (int) int, n int) int {
	return f(n)
}

pub struct Box {
pub:
	k int
	v int = match size {
		3 {
			k := size * 2
			k + 1
		}
		else {
			0
		}
	}
}



fn main() {
	println(Box{}.v)
}
