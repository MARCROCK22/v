fn show(mut o ?[]int) {
	s := if o != none { '${o}' } else { 'none' }
	println(s)
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
