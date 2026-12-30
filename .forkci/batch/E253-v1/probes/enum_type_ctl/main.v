@[generated]
module main

enum Level {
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
	show(Level.low)
	show(1)
}
