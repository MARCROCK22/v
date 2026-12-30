type Value = int | string

fn main() {
	v := ?Value(Value(7))
	if v != none {
		match v {
			int {
				println(v)
				println(v.str())
				println('a' + v.str())
				println(v + 1)
			}
			string {
				println(v)
			}
		}
	}
}
