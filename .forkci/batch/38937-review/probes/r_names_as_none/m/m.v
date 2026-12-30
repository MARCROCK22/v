module m

pub struct Circle {
pub:
	r int = 7
}

pub type Shape = Circle | int

pub struct Box {
pub:
	k int
	v []int = [Shape(Circle{})].map((it as Circle).r)
}
