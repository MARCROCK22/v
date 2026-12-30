struct Receiver {
	n int = 7
}

fn (r Receiver) show[T](list ...map[string]T) string {
	return '${T.name} ${list.len}'
}

fn main() {
	r := Receiver{}
	println(r.show({
		'a': 1
	}))
}
