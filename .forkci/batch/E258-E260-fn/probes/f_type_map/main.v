fn table() ?map[string]int {
	return none
}

fn main() {
	x := table() or {
		{
			'a': 1
		}
	}
	println(x)
}
