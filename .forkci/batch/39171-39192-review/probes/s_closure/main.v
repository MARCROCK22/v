fn main() {
	a := 5
	f := fn [a] (b int) int {
		return a - -b
	}
	println(f(3))
	println([1, 2].map(it - -it))
	println([1, 2].filter(it - -it > 2))
}
