type Value = int | string

fn main() {
	list := [?Value(Value(1)), ?Value(none), ?Value(Value('b'))]
	for v in list {
		if v != none {
			match v {
				int { println('int ${v}') }
				string { println('string ${v}') }
			}
		} else {
			println('none')
		}
	}
	x := ?Value(Value(9))
	show := fn [x] () string {
		if x != none {
			if x is int {
				return 'closure ${x}'
			}
		}
		return 'none'
	}
	println(show())
}
