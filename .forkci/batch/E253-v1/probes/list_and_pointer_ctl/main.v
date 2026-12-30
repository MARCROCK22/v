@[generated]
module main

struct Thing {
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
	show([Thing{1}])
	show(&Thing{1})
}
