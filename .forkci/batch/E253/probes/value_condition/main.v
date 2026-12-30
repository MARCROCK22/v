@[generated]
module main

struct thing {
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
	show(thing{1})
	show(1)
}
