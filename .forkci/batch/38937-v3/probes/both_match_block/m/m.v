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
	k int
	v int = match size {
		3 {
			n := twice(size)
			n + 1
		}
		else {
			2
		}
	}
}
