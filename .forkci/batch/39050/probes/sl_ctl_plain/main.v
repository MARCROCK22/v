fn plain(x []string) []string {
	return x
}

fn main() {
	a := ['a', 'b']
	println(plain(a)[0..1].join('-'))
	println(plain(a)[1..].map(it + 'x').join('-'))
}
