interface Any {}

fn main() {
	any := Any([1, 2])
	if any is []int {
		println(any.len)
	} else {
		println('something else')
	}
}
