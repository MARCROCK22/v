fn set(mut o ?[]int) {
	o = [7, 8]
}

fn main() {
	mut o := ?[]int([1])
	set(mut o)
	if v := o {
		println(v.len)
	}
}
