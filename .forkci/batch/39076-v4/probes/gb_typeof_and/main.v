fn run[T](o ?T) {
	if o != none && typeof(o).name == 'int' {
		println('yes')
	}
	if o == none || typeof(o).name != 'int' {
		println('no')
	}
}

fn plain(o ?int) {
	if o != none && typeof(o).name == 'int' {
		println('yes')
	}
	if o == none || typeof(o).name != 'int' {
		println('no')
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
