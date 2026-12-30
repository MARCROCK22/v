type Jobs = chan int

fn main() {
	queue := Jobs{len: 1}
	println(queue)
}
