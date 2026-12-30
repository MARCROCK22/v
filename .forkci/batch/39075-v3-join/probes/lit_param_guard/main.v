fn main() {
	f := fn (mut o ?[]int) {
		if o == none {
			println('none')
			return
		}
		println(o)
		o << 3
		println('${o} ${o.str()} ${o.len}')
	}
	mut o := ?[]int([1, 2])
	f(mut o)
	println(o or { return })
	mut empty := ?[]int(none)
	f(mut empty)
}
