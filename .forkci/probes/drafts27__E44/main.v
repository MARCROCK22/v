type Value = int | string

fn main() {
	v := ?Value(Value(7))
	if v != none {
		match v {
			int { println('int ${v}') }
			string { println('string ${v}') }
		}
	}
}
