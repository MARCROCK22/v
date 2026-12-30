__global list = [chan int{cap: 1}, chan int{cap: 2}]!

fn main() {
	println(list[0].cap)
	println(list[1].cap)
}
