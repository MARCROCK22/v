fn show(mut o ?[]int) {
	if o != none && '${o}' == '[1, 2]' {
		println(o)
	}
	if o == none || '${o}' != '[1, 2]' {
		println('no')
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
