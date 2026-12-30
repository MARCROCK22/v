type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		mut list := [3, 1, 2]
		list.sort(|other, value| other > value)
		println(list)
		println(value.len)
	}
}
