interface Any {}

fn main() {
	any := Any(chan string{cap: 2})
	if any is chan int {
		println('chan int')
	} else {
		println('something else')
	}
}
