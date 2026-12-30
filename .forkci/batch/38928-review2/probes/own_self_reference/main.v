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

pub struct Obj {
pub:
	name  string = "o"
	items []Json
	next  ?&Obj
	one   &Json = unsafe { nil }
}

pub type Json = Obj | int | []Json

pub struct HasJson {
pub:
	j Json = Json{}
}

pub type Tree = []Tree | int

pub struct HasTree {
pub:
	t Tree = Tree{}
}


fn main() {
	j := HasJson{}.j
	if j is Obj {
		println(j.name)
		println(j.items.len)
	}
	t := HasTree{}.t
	println(t is []Tree)
}
