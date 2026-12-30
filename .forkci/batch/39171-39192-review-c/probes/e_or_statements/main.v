fn find(n int) ?int {
	if n == 3 {
		return none
	}
	return n
}

fn main() {
	values := [
		find(3) or {
			y := 4
			y + 1
		}
		-2
	]
	println(values)
	println([find(3) or { 5 } -2])
}
