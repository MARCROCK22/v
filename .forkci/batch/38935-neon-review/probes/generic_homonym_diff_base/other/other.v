module other

pub type Id = int

pub fn (i Id) str() string {
	return 'other(${int(i)})'
}

pub fn list_of[T](x T) []T {
	return [x, x]
}

pub fn show_list[T](x T) string {
	a := list_of(x)
	return '${list_of(x)} ${a} ${a.str()}'
}
