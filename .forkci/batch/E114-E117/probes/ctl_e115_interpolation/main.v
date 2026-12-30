fn show(o ?int) {
	if o != none {
		println('${o}')
		println(o + 1)
	}
}

fn main() {
	show(?int(7))
}
