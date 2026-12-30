struct Box {
	v map[string]int = {
		'a': 1
	}
}

fn box() Box {
	return Box{}
}

fn main() {
	println(box().v['a'] or { 0 })
	println(box().v.len)
}
