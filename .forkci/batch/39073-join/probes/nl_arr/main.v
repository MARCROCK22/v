fn text(o ?[]int) string {
	v := o or { return 'none' }
	return '${v}'
}

fn change(mut o ?[]int) {
	o = [2, 3]
}

fn main() {
	mut o := ?[]int([1])
	f := fn (mut o ?[]int) {
		if o != none {
			change(mut o)
			println(o.len)
		}
	}
	f(mut o)
	println(text(o))
}
