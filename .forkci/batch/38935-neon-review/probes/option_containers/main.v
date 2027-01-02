type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn one(ok bool) ?Id {
	if !ok {
		return none
	}
	return Id(1)
}

fn opt_of[T](x T) ?T {
	return x
}

fn opt_arr() []?Id {
	mut a := []?Id{}
	a << Id(2)
	a << none
	return a
}

fn map_opt() map[string]?Id {
	mut m := map[string]?Id{}
	m['a'] = Id(3)
	m['b'] = none
	return m
}

fn main() {
	println(one(true))
	println('${one(true)}')
	println('${one(false)}')
	println('${opt_of(Id(4))}')
	println('${opt_arr()}')
	println(opt_arr().str())
	println('${map_opt()}')
	println(map_opt().str())
}
