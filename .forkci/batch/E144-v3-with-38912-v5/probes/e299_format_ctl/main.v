struct Dog {
	n string
}

struct Cat {
	n   string
	age int
}

interface Animal {
	n string
}

fn has_name(a Dog) bool {
	if a.n.len > 0 {
		text := '${a:s}'
		return text.contains('rex')
	}
	return false
}

fn main() {
	println(has_name(Dog{'rex'}))
	println(has_name(Dog{'tom'}))
}
