fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	$if T is string {
		t := spawn f(x)
		println(t.wait())
	} $else {
		t := spawn f(x)
		r := t.wait()
		println(r)
	}
}

fn main() {
	run(1)
	run('s')
}
