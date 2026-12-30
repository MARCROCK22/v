@[generated]
module main

struct Thing {
	n int
}

fn show[T](x T) {
	$if T.pointee_type is Thing {
		println('pointer to it')
	} $else {
		println('other')
	}
}

fn main() {
	show(&Thing{1})
	show(Thing{1})
	show(&[1])
}
