fn main() {
	mut flags := [true, false]
	for mut f in flags {
		if f {
			f = false
			println('on')
		} else {
			println('off')
		}
		if (f) {
			println('still')
		}
		word := if f { 1 } else { 2 }
		println(word)
	}
	println(flags)
}
