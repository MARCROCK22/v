struct Reader {}

fn (r Reader) size(p &[]int) int {
	return p.len
}

fn show(mut o ?[]int) {
	if o != none {
		println(Reader{}.size(&o))
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
