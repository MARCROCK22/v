fn many[T](list ...?T) string {
	return '${T.name} ${list.len}'
}

fn main() {
	some := ?int(5)
	println(many(some, none))
	println(many(none, some))
}
