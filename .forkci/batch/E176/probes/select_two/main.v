type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		ch := chan int{cap: 1}
		other := chan int{cap: 1}
		ch <- 7
		select {
			value := <-ch {
				println(value + 1)
			}
			n := <-other {
				println(n + value.len)
			}
		}
		println(value.len)
	}
}
