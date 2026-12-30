fn main() {
	inc := fn (mut n []int) {
		n << 1000
	}
	mut a := [1]
	inc(mut a)
	println(a)
}
