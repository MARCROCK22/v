import time

fn yes() bool {
	return true
}

fn main() {
	println(if yes() { time.second } else { time.minute })
}
