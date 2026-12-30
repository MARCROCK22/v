fn run[T](o ?T) {
	println(typeof(o).name)
	if o != none {
		println(typeof(o).name)
	}
	if o == none {
		return
	}
	println(typeof(o).name)
}

fn plain(o ?int) {
	println(typeof(o).name)
	if o != none {
		println(typeof(o).name)
	}
	if o == none {
		return
	}
	println(typeof(o).name)
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
