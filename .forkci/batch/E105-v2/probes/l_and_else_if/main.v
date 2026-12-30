type Value = int | string

fn run(value Value) {
	if value is int && value > 3 {
		println('int')
	} else if value is string && value.len > 2 {
		println('long')
	} else {
		println('other')
	}
}

fn main() {
	run(Value('abc'))
}
