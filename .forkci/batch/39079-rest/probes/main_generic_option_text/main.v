type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn value[T](x T) {
	o := ?T(x)
	if o != none {
		println('${o}')
	}
}

fn main() {
	value(Id(1))
}
