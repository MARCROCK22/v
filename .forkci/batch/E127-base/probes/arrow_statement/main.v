fn main() {
	ch := chan int{cap: 2}
	ch <- 1
	ch <- 2
	n := 5
	<-ch
	m := <-ch
	println(n)
	println(m)
}
