fn text(mut a ?[]int, c bool) string {
	if a == none || c {
		return 'none'
	}
	return '${a or { [0] }} ${a}'
}

fn main() {
	mut p := ?[]int([1, 2])
	println(text(mut p, false))
	println(text(mut p, true))
}
