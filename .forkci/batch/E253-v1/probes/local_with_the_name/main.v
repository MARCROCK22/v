@[generated]
module main

struct thing {
	n int
}

fn show[T](x T) {
	thing := x
	$if thing is int {
		println('int')
	} $else {
		println('other')
	}
	$if thing is $struct {
		println('struct')
	} $else {
		println('no struct')
	}
}

fn show_param[T](thing T) {
	$if thing is int {
		println('int')
	} $else {
		println('other')
	}
}

fn show_plain(thing int) {
	$if thing is int {
		println('int')
	} $else {
		println('other')
	}
}

fn main() {
	show(1)
	show_param(1)
	show_plain(1)
}
