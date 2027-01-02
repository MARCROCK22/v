module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub struct Box {
pub:
	id Id
}

pub fn show() {
	x := Id(7)
	println(x)
	println('${x}')
	println(Id(8))
	println(Box{
		id: x
	})
}
