type Value = int | string

const value = Value('abc')

fn run() {
	match true {
		value is int && value > 3 { println('int') }
		value is string && value.len == 3 && value[0] == `a` { println('text') }
		else { println('else') }
	}
}

fn main() {
	run()
}
