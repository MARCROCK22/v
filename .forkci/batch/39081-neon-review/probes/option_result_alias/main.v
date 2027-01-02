type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn maybe[T](x T) ?T {
	return x
}

fn ok_res[T](x T) !T {
	return x
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(maybe(Id(2)) or { Id(0) })
	println(ok_res(Id(3)) or { Id(0) })
	println(same(maybe(Id(4)) or { Id(0) }))
	println(same(ok_res(Id(5)) or { Id(0) }))
}
