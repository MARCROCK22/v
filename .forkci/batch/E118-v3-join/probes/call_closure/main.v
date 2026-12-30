const inc = adder(7)

fn adder(v int) fn (mut []int) {
	return fn [v] (mut n []int) {
		n << v
	}
}

fn main() {
	mut a := [1]
	inc(mut a)
	println(a)
}
