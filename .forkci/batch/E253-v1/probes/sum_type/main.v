@[generated]
module main

type choice = int | string

fn make() choice {
	return 3
}

fn show[T](x T) {
	$if T is $sumtype {
		println('sum type')
	} $else {
		println('other')
	}
}

fn main() {
	show(make())
	show(1)
}
