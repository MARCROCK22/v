fn find[T](x T, m map[string]T) string {
	_ = x
	return '${T.name} ${m.len}'
}

fn run[T](o ?T, m map[string]?T) {
	if o != none {
		println(find(o, m))
	}
}

fn main() {
	run(?int(3), {
		'a': ?int(3)
	})
}
