type Value = int | string

const value = Value('abc')

fn add(mut n []int) {
	n << 4
}

fn main() {
	if value is string {
		if true {
			mut value := [1]
			add(mut value)
			println(value)
		}
		println(value.len)
	}
}
