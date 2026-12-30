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

pub struct Opt1 {
pub:
	shape ?Shape = Shape{}
}

pub struct Opt2 {
pub:
	item ?Item = Item{}
}

pub struct Opt3 {
pub:
	shape ?Shape
}


fn main() {
	if s := Opt1{}.shape {
		println(s.name())
	} else {
		println('none')
	}
	if i := Opt2{}.item {
		println(i.shape.name())
	} else {
		println('none')
	}
	println(Opt3{}.shape == none)
}
