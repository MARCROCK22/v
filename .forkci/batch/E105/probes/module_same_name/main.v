import geo

const value = geo.Value(7)

fn main() {
	match value {
		string { println(value.len) }
		int { println(value + 1) }
	}
	match geo.value {
		int { println(geo.value + 1) }
		string { println(geo.value.len) }
	}
}
