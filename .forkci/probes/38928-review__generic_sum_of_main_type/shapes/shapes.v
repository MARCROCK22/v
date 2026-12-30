module shapes

pub struct Circle {
pub:
	radius int = 7
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Nothing {}

pub type Opt[T] = T | Nothing

pub struct GenOpt[T] {
pub:
	o Opt[T] = Opt[T]{}
}
