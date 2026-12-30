fn fail() !int {
	return error('no way')
}

fn main() {
	n := fail() or { panic(err) }
	println(n)
}
