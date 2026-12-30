struct Receiver {
	n int = 7
}

fn (r Receiver) many[T](list ...map[string]T) int {
	return list.len
}

fn main() {
	r := Receiver{}
	maps := [{
		'a': 1
	}]
	println(r.many(maps))
}
