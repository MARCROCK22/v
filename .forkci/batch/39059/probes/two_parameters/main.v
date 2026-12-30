struct Receiver {
	n int = 7
}

fn (r Receiver) show[A, B](first A, list ...B) string {
	return '${A.name} ${B.name} ${list.len}'
}

fn main() {
	r := Receiver{}
	println(r.show(1, 'a', 'b'))
	println(r.show('a', 1))
}
