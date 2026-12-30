type Value = int | string

fn main() {
	o := ?Value(Value(7))
	if v := o {
		match v {
			int { println('int ${v}') }
			string { println('string ${v}') }
		}
	}
}
