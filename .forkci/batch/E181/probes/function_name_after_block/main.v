fn shown(v bool) string {
	return '${v}'
}

fn run[T](x T) {
	if true {
		shown := 7
		println(shown)
	}
	f := shown
	println(f(true))
	println(x)
}

fn main() {
	run('s')
}
