type Value = ?int | string

fn text(v Value) string {
	match v {
		?int {
			if v != none {
				return 'int ${v}'
			}
			return 'no int'
		}
		string {
			return 'string ${v}'
		}
	}
}

fn main() {
	println(text(Value(?int(3))))
	println(text(Value(?int(none))))
	println(text(Value('x')))
}
