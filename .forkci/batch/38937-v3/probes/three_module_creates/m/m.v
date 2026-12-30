module m

pub struct Circle {
pub:
	r int = 7
}

pub fn (c Circle) area() int {
	return c.r
}

pub enum Kind {
	a
	b = 5
}

pub type Shape = Circle | int

pub type Num = int

pub interface HasArea {
	area() int
}

const size = 3
const items = [1, 2]

fn twice(n int) int {
	return n * 2
}

fn find(n int) ?int {
	return n
}

fn show(s Shape) string {
	return if s is Circle { 'circle' } else { 'int' }
}

fn same[T](x T) T {
	return x
}

pub struct Box {
pub:
	a [2]int = [2]int{init: size}
	b []int = items.map(it + size)
	c int = match size {
		3 { 1 }
		else { 2 }
	}
	d int = if x := find(size) { x } else { 0 }
	e int = twice(size)
}
