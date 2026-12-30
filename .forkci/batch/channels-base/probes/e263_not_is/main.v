interface Any {}

fn main() {
	any := Any('text')
	if any !is chan int {
		println('something else')
	}
}
