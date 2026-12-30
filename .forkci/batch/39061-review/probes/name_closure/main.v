import near

fn main() {
	n := 4
	add := fn [n] (x int) int {
		return n + x
	}
	println(add(near.count()))
}
