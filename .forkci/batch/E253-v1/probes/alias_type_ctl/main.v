@[generated]
module main

type Number = int

fn make() Number {
	return 3
}

fn show[T](x T) {
	$if T is $alias {
		println('alias')
	} $else {
		println('no alias')
	}
	$if T is int {
		println('int')
	} $else {
		println('not int')
	}
	$if T.unaliased_typ is int {
		println('int behind it')
	} $else {
		println('not int behind it')
	}
}

fn main() {
	show(make())
	show('a')
}
