@[generated]
module main

struct thing {
	n int
}

fn show[T](xs []T) {
	for x in xs {
		$if x is $struct {
			println('struct ${x.n}')
		} $else {
			println('other')
		}
	}
	f := fn [xs] [T] () {
		$if T is $struct {
			println('struct in it')
		} $else {
			println('other in it')
		}
		println(xs.len)
	}
	f()
}

fn main() {
	show([thing{1}, thing{2}])
	show([5])
}
