const queue = {
	'a': chan int{cap: 1}
}

fn main() {
	c := queue['a'] or { panic('none') }
	c <- 1
	println(<-c)
}
