fn get(ch chan int, flag bool) {
	mut calls := 0
	value := if flag {
		calls = 3
		<-ch
	} else {
		100
	}
	println(calls)
	println(value)
}

fn main() {
	ch := chan int{cap: 1}
	ch <- 7
	get(ch, true)
	get(ch, false)
}
