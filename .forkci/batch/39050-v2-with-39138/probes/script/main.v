fn same[T](x T) T {
	return x
}

a := ['a', 'b']
println(same(a)[7] or { 'none' })
