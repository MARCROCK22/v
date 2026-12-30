fn main() {
	mut o := ?int(3)
	f := fn [mut o] () {
		if v := o {
			println('some ${v}')
		}
	}
	f()
}
