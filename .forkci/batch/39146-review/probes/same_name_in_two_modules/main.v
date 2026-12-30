import one
import two as other

const step = twice

fn twice(n int) int {
	return n * 2
}

fn main() {
	mut l := []int{}
	println(one.step(mut l))
	println(other.step(l))
	println(step(4))
}
