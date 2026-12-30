@[generated]
module main

struct Thing {
	n int
}

fn show(x Thing) {
	$if x is $struct {
		println('struct')
	} $else {
		println('other')
	}
	$if x is Thing {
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
	show(Thing{1})
	y := Thing{2}
	$if y is $struct {
		println('struct')
	} $else {
		println('other')
	}
}
