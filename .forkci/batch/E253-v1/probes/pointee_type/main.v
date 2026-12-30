@[generated]
module main

struct thing {
	n int
}

fn show[T](x T) {
	$if T.pointee_type is thing {
		println('pointer to it')
	} $else {
		println('other')
	}
}

fn main() {
	show(&thing{1})
	show(thing{1})
	show(&[1])
}
