module ids

pub struct Node {
pub:
	n int
}

pub fn (n Node) str() string {
	return 'ids-node(${n.n})'
}

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub type Val = Id | string

pub interface Shower {
	str() string
}

pub fn run() {
	nd := Node{ n: 5 }
	println(nd)
	println(Node{ n: 6 })
	v := Val(Id(7))
	if v is Id {
		println(v)
	}
	s := Shower(Id(8))
	println(s.str())
}
