type Jobs = chan int

fn main() {
	queue := Jobs{cap: -1}
	println(queue)
}
