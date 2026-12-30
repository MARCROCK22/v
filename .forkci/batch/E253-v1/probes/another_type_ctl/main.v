@[generated]
module main

struct Thing {
	n int
}

fn show[T](x T) {
	$if T is int {
		println('int')
	} $else {
		println('other')
	}
}

fn main() {
	show(Thing{1})
	show(1)
}
