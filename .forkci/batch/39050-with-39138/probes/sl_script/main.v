fn same[T](x T) T {
	return x
}

a := ['a', 'b']
println(same(a)[0..1].join('-'))
