fn plain(x []string) []string {
	return x
}

fn main() {
	println(plain(['a'])[0..1].missing())
}
