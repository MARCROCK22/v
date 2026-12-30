import geo as g

fn main() {
	println(g.size())
	g.show()
	match g.value {
		int { println(g.value + 1) }
		string { println(g.value.len) }
	}
	if g.value is string && g.value.len == 3 {
		println(g.value)
	}
}
