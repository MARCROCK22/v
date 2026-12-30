fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	return T.name
}

fn id[T](x T) T {
	return x
}

fn same[T](a T, b T) string {
	return T.name
}

fn opt[T](x ?T) string {
	return T.name
}

fn first[T](a []T) string {
	return T.name
}

fn count[T](all ...T) string {
	return '${T.name} ${all.len}'
}

fn back[T](o ?T) ?T {
	if o != none {
		return id(o)
	}
	return none
}

fn pay[T](o ?T, d T) T {
	if o == none {
		return id(d)
	}
	return id(o)
}

fn main() {
	println(back(?int(3)) or { 0 })
	println(back(?int(none)) or { 0 })
	println(pay(?int(3), 7))
	println(pay(?int(none), 7))
}
