import geo { value }

fn main() {
	match value {
		int { println(value + 1) }
		string { println(value.len) }
	}
	if value is string && value.len == 3 {
		println(value)
	}
}
