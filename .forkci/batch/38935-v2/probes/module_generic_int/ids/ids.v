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

pub fn text_of[T](x T) {
	println(list())
	println(wrap(Id(4)))
}

pub fn text_of_arg[T](x T) {
	println(wrap(x))
	list := wrap(x)
	println('${list}')
}
