fn main() {
	array := fn (n int) int {
		return n + 1
	}
	f := fn [array] (n int) int {
		return array(n)
	}
	println(f(2))
}
