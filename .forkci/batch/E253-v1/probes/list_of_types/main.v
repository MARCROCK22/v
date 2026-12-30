@[generated]
module main

struct thing {
	n int
}

fn show[T](x T) {
	$if T in [int, thing] {
		println('in the list')
	} $else {
		println('other')
	}
}

fn main() {
	show(thing{1})
	show(1)
}
