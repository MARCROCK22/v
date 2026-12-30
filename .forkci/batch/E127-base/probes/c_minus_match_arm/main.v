fn get(n int) int {
	return match n {
		1 {
			println('one')
			-1
		}
		else {
			100
		}
	}
}

fn main() {
	println(get(1))
	println(get(2))
}
