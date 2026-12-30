type Jobs = chan int

fn main() {
	queue := Jobs{cap: 'a'}
	println(queue)
}
