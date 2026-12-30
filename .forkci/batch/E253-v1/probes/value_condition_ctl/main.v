@[generated]
module main

struct Thing {
	n int
}

fn show[T](x T) {
	$if x is $struct {
		println('struct')
	} $else {
		println('other')
	}
}

fn main() {
	show(Thing{1})
	show(1)
}
