@[generated]
module main

enum level {
	low
	high
}

fn show[T](x T) {
	$if T is $enum {
		println('enum')
	} $else {
		println('other')
	}
}

fn main() {
	show(level.low)
	show(1)
}
