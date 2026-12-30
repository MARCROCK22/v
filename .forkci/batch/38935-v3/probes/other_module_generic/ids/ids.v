module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn wrap[T](x T) []T {
	return [x]
}

pub fn show() {
	println(wrap(Id(4)))
}
