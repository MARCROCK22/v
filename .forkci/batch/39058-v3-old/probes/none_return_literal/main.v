fn main() {
	show := fn (o ?int) {
		if o == none {
			return
		}
		println(o + 1)
	}
	show(3)
}
