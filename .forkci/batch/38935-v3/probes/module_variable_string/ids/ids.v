module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn list() []Id {
	return [Id(1)]
}

pub fn by() map[string]Id {
	return {
		'k': Id(2)
	}
}

pub fn wrap[T](x T) []T {
	return [x]
}

pub fn show() {
	x := list()
	println(x)
	println('${x} ${x.str()}')
	y := by()
	println(y)
}
