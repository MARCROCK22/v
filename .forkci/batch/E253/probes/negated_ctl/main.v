@[generated]
module main

struct Thing {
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
	show(Thing{1})
	show(1)
}
