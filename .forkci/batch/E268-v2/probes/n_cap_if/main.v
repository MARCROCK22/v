fn capacity(ch chan int) int {
	return ch.cap
}

fn size() ?int {
	return none
}

fn main() {
	big := true
	println(capacity(chan int{cap: if big { 5 } else { 1 }}))
	println(capacity(chan int{cap: size() or { 7 }}))
}
