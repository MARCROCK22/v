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

pub struct Nothing {}

pub type Opt[T] = Nothing | T

pub struct HasOpt {
pub:
	o Opt[int] = Opt[int]{}
}

pub struct GenOpt[T] {
pub:
	o Opt[T] = Opt[T]{}
}


fn main() {
	println(HasOpt{}.o is Nothing)
	println(GenOpt[int]{}.o is Nothing)
}
