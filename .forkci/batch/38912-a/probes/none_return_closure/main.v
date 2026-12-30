fn val(x int) string {
	return '${x}'
}

fn main() {
	f := fn (o ?int) {
		if o == none {
			return
		}
		println(val(o))
	}
	f(3)
}
