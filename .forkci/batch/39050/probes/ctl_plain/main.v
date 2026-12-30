fn plain(x []string) []string {
	return x
}

fn main() {
	a := ['a', 'b']
	println(plain(a)[7] or { 'none' })
	println(plain(a)[1] or { 'none' })
}
