fn maybe[T](x T, ok bool) ?T {
	if ok {
		return x
	}
	return none
}

fn main() {
	println(maybe('a', false) or { 'none' })
	println((maybe(['a'], true) or { ['b'] })[0])
}
