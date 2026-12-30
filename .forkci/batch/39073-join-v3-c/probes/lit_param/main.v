fn main() {
	f := fn (mut o ?[]int) {
		if o != none {
			println(o)
			println('${o}')
		}
	}
	mut o := ?[]int([1, 2])
	f(mut o)
}
