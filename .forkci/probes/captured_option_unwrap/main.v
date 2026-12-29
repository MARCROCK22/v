fn main() {
	mut o := ?int(3)
	f := fn [mut o] () int {
		if v := o {
			return v
		}
		return -1
	}
	println(f())
	o = none
}
