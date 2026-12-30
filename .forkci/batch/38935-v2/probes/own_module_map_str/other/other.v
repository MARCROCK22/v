module other

pub type Id = int

pub fn (i Id) str() string {
	return 'other(${int(i)})'
}

pub struct Box {
pub:
	ids  []Id
	by   map[string]Id
	pair [2]Id
}

pub fn list() []Id {
	return [Id(1)]
}

pub fn by() map[string]Id {
	return {
		'k': Id(2)
	}
}

pub fn pair() [2]Id {
	return [Id(3), Id(4)]!
}

pub fn box() Box {
	return Box{
		ids:  list()
		by:   by()
		pair: pair()
	}
}

pub fn show() {
	println(list())
	println('${by()}')
	x := pair()
	println('${x}')
	println(box().ids)
}
