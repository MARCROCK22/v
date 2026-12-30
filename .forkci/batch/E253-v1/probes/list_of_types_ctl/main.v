@[generated]
module main

struct Thing {
	n int
}

fn show[T](x T) {
	$if T in [int, Thing] {
		println('in the list')
	} $else {
		println('other')
	}
}

fn main() {
	show(Thing{1})
	show(1)
}
