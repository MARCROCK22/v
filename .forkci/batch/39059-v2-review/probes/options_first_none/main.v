struct Receiver {
	n int = 7
}

fn (r Receiver) many[T](list ...?T) string {
	return '${T.name} ${list.len}'
}

fn main() {
	r := Receiver{}
	some := ?int(5)
	println(r.many(some, none))
	println(r.many(none, some))
}
