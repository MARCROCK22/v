interface Any {}

fn main() {
	any := Any('text')
	if any is chan int {
		println('a channel')
	} else {
		println('something else')
	}
}
