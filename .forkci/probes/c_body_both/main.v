type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list_of[T](x T) []T {
	return [x, x]
}

fn by_of[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn opt_of[T](x T) ?[]T {
	return [x]
}

fn plain() []Id {
	return [Id(8)]
}

fn show[T](x T) {
	println(list_of(x))
	println('${list_of(x)}')
	println(list_of(x).str())
	println(list_of[T](x))
	y := list_of(x)
	println(y)
	println(list_of(x).map(it.str()))
	println(list_of(x).filter(it == x))
	z := list_of(x).filter(it == x)
	println(z)
	println(by_of(x))
	println(opt_of(x))
	o := opt_of(x) or { [] }
	println(o)
	println(opt_of(x) or { [] })
	println(plain())
	println([x])
	w := [x]
	println(w)
	println([1])
	println(typeof(list_of(x)).name + ' ' + typeof(y).name + ' ' + typeof(z).name + ' ' +
		typeof(o).name)
	println('--')
}

fn main() {
	show(1)
	show(Id(2))
	show('s')
}
