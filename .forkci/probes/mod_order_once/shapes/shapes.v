module shapes

pub struct Circle {
pub:
	radius int = 7
}

pub struct Square {}

pub type Shape = Circle | Square

pub fn (s Shape) name() string {
	return match s {
		Circle { 'circle ${s.radius}' }
		Square { 'square' }
	}
}

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}

__global calls int

pub fn next() int {
	calls++
	return calls
}

pub struct Count {
pub:
	id int = next()
}

pub type Counted = Count | int

pub struct HasCount {
pub:
	c Counted = Counted{}
}
