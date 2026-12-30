type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		mut list := [3, 1, 2]
		list.sort(|a, b| a < b)
		println(list)
		println([1, 2].map(|n| n * 2))
		println(value.len)
	}
}
