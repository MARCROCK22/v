type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			value := 9
			println(value)
			println('${value}')
		}
		println(value)
	}
}
