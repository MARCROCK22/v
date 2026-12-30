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

pub struct Ref1 {
pub:
	shape &Shape = &Shape{}
}

pub struct Ref2 {
pub:
	item &Item = &Item{}
}


fn main() {
	p := &Item{}
	println(p.shape.name())
	println(Ref1{}.shape.name())
	println(Ref2{}.item.shape.name())
	r := &Ref1{}
	println(r.shape.name())
}
