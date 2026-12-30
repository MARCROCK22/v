fn main() {
	queue := {
		'a': chan int{cap: 1}
	}
	c := queue['a'] or { panic('none') }
	c <- 1
	println(<-c)
}
