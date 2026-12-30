@[generated]
module main

struct thing {
	n int
}

fn show[T](x T) {
	$if T is $array {
		println('array')
	} $else {
		println('other')
	}
}

fn main() {
	show([thing{1}])
	show(&thing{1})
}
