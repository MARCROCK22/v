fn plain(x []string) []string {
	return x
}

fn main() {
	a := ['a', 'b']
	println(plain(a).clone().last())
}
