fn join(a []int, s string) string {
	return '${a}|${s}'
}

fn panic_free(s string) {
	println(s)
}

fn show(mut o ?[]int) {
	if o != none {
		println(join(o, '${o}'))
		eprintln(o)
		panic_free('${o}' + o.str())
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
