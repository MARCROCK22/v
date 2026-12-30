fn f(list []int) int {
	o := ?map[string]int({
			'a': list[0]
		})
	if o != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([1, 2]))
}
