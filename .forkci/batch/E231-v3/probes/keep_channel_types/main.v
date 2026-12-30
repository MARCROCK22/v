fn main() {
	a := chan string{cap: 1}
	b := chan []int{cap: 1}
	a <- 'x'
	b <- [1, 2]
	a.close()
	b.close()
	println(<-a or { 'none' })
	println(<-a or { 'none' })
	println(<-b or { []int{} })
	println(<-b or { []int{} })
}
