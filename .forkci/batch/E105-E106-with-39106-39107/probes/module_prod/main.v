import geo

fn main() {
	println(geo.size())
	geo.show()
	match geo.value {
		int { println(geo.value + 1) }
		string { println(geo.value.len) }
	}
	if geo.value is string && geo.value.len == 3 {
		println(geo.value)
	}
}
