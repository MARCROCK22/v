fn table() ?map[string]int {
	return none
}

const x = table() or {
	{
		'a': 1
	}
}

fn main() {
	println(x)
}
