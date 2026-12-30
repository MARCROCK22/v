fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn main() {
	println([]string{len: 2, init: kind(index)})
}
