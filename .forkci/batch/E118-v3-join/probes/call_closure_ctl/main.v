fn adder(v int) fn (mut []int) {
	return fn [v] (mut n []int) {
		n << v
	}
}

fn main() {
	inc := adder(7)
	mut a := [1]
	inc(mut a)
	println(a)
}
