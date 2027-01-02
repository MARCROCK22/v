module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

struct Node {
	id   Id
	next ?&Node
}

pub fn show() {
	b := &Node{
		id: Id(7)
	}
	println(b.id)
	println('${b.id}')
}
