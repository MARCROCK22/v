type Lines = []chan int

fn main() {
	lines := Lines([chan int{cap: 2}])
	lines.first() <- 4
	println(<-lines.last() + 1)
}
