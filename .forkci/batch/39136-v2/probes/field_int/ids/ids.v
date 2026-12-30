module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

struct Box {
	id Id
}

pub fn show() {
	b := Box{
		id: Id(7)
	}
	println(b.id)
	println('${b.id}')
	x := b.id
	println(x)
}
