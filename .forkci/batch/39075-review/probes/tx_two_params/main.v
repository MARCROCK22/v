fn text(mut a ?[]int, mut b ?map[string]int) string {
	if a != none && b != none {
		return '${a} ${b} ${a}'
	}
	return 'none'
}

fn main() {
	mut p := ?[]int([1])
	mut q := ?map[string]int({
		'a': 1
	})
	println(text(mut p, mut q))
	q = none
	println(text(mut p, mut q))
}
