module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show_with[T](v T) {
	_ = v
	make := fn () Id {
		return Id(7)
	}
	x := make()
	println(x)
	println('${x}')
}
