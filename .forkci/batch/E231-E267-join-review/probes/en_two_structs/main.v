struct First {
	n int = seconds['a'].n + 1
}

struct Second {
	n int = firsts['a'].n + 1
}

const firsts = {
	'a': First{
		n: 1
	}
}
const seconds = {
	'a': Second{
		n: 10
	}
}

fn main() {
	items := map[string]First{}
	println(items['x'].n)
	others := map[string]Second{}
	println(others['x'].n)
}
