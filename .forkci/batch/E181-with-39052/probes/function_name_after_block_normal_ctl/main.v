fn shown(v bool) string {
	return '${v}'
}

fn main() {
	if true {
		shown := 7
		println(shown)
	}
	f := shown
	println(f(true))
}
