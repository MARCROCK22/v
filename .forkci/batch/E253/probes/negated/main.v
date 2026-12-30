@[generated]
module main

struct thing {
	n int
}

fn show[T](x T) {
	$if T !is int {
		println('not int')
	} $else {
		println('int')
	}
}

fn main() {
	show(thing{1})
	show(1)
}
