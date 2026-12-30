fn main() {
	mut o := ?int(3)
	f := fn [mut o] () {
		c := o
		println(c)
	}
	f()
}
