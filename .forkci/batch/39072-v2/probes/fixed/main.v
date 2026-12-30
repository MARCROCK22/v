type Three = [3]int

fn main() {
	a := Three([1, 2, 3]!)
	println(a.last() + 1)
	println(a.first() + 1)
	println(a.filter(it > 1)[0] + 1)
	println(a.contains(2))
}
