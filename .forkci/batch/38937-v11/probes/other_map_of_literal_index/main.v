struct Box {
	v map[string]int = {
		'a': 1
	}
}

fn box() Box {
	return Box{}
}

fn main() {
	println(Box{}.v['a'])
	println(box().v.len)
}
