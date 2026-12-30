fn show(o ?int) {
	if o == none {
		return
	}
	println(o + 1)
}

fn main() {
	show(3)
}
