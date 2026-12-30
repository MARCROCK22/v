const queue = [chan int{cap: 1}, chan int{cap: 3}]!

fn main() {
	c := queue[1]
	c <- 1
	println(<-c)
	println(queue[0].cap)
	println(c.cap)
}
