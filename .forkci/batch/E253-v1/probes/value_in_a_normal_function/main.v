@[generated]
module main

struct thing {
	n int
}

fn show(x thing) {
	$if x is $struct {
		println('struct')
	} $else {
		println('other')
	}
	$if x is thing {
		println('same')
	} $else {
		println('not the same')
	}
	$if x is int {
		println('int')
	} $else {
		println('not int')
	}
}

fn main() {
	show(thing{1})
	y := thing{2}
	$if y is $struct {
		println('struct')
	} $else {
		println('other')
	}
}
