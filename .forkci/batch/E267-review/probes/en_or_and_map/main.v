struct First {
	n int = seconds['a'].n + 1
}

struct Second {
	n int = (find() or { First{ n: 5 } }).n
}

const seconds = {
	'a': Second{
		n: 10
	}
}

fn find() ?First {
	return none
}

fn main() {
	items := map[string]First{}
	println(items['x'].n)
	println(Second{}.n)
}
