fn show(mut o ?[]int) {
	if o != none {
		n := if o.str().len > 3 { 'long ' + o.str() } else { 'short' }
		println(n)
		println([o.str(), 'x'])
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
