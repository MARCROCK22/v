type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn size() ?int {
	return none
}

fn main() {
	big := true
	println(capacity(Jobs{cap: if big { 5 } else { 1 }}))
	println(capacity(Jobs{cap: size() or { 7 }}))
}
