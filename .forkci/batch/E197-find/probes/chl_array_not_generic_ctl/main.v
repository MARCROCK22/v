fn main() {
	c := chan []int{cap: 1}
	c <- [1]
	r := <-c
	println(r)
}
