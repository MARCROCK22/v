@[generated]
module main

struct thing {
	n int
}

fn show[T](x T) {
	$if T is $struct && T !is int {
		println('first')
	} $else {
		println('not first')
	}
	$if T is int || T is $struct {
		println('second')
	} $else {
		println('not second')
	}
	$if !(T is $struct) {
		println('third')
	} $else {
		println('not third')
	}
	$if T !in [int, string] {
		println('fourth')
	} $else {
		println('not fourth')
	}
}

fn main() {
	show(thing{1})
	show('a')
}
