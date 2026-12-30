fn main() {
	mut opts := []?int{}
	opts << 1
	opts << none
	for mut o in opts {
		if v := o {
			println(v + 1)
		} else {
			println('none')
		}
		o = 7
	}
	for o in opts {
		println(o or { 0 })
	}
}
