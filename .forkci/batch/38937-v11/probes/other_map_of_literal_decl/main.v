struct Box {
	v map[string]int = {
		'a': 1
	}
}

fn box() Box {
	return Box{}
}

fn main() {
	x := Box{}.v['a'] or { 0 }
	println(x)
	println(box().v.len)
}
