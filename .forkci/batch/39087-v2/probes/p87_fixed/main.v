fn show(mut a [3]int) {
	a[0] = 7
	println(a.str())
	println(a)
	println('${a}')
	println((a).str())
}

fn text(mut a [2]string) string {
	return a.str() + '!'
}

fn plain(a [3]int) {
	println(a.str())
}

fn main() {
	mut a := [1, 2, 3]!
	show(mut a)
	plain(a)
	mut t := ['x', 'y']!
	println(text(mut t))
}
