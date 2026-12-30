const data = [1, 2]

fn fill[T](data &T, count int) {
	for i in 0 .. count {
		unsafe {
			data[i] = T(7)
		}
	}
}

fn main() {
	mut numbers := [0, 0]
	unsafe {
		fill(&numbers[0], 2)
	}
	println(numbers)
	println(data)
}
