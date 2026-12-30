type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) label() string {
	return 'label ${int(i)}'
}

fn name_of[T](x T) string {
	return T.name
}

fn run[T](x T) {
	one := fn [T](x T) T {
		return x
	}
	v := one(x)
	println(v.label())
}

fn main() {
	run(Id(2))
}
