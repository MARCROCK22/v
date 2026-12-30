struct Item {
	n int
}

fn ints() []int {
	return [1, 2]
}

fn items() []Item {
	return [Item{3}]
}

fn counts() map[string]int {
	return {
		'a': 4
	}
}

fn lists() map[string][]int {
	return {
		'a': [5]
	}
}

fn nested() [][]string {
	return [['x'], ['y', 'z']]
}

fn fixed() [2]int {
	return [6, 7]!
}

fn start_ints() thread []int {
	return spawn ints()
}

fn start_items() thread []Item {
	return spawn items()
}

fn start_counts() thread map[string]int {
	return spawn counts()
}

fn start_lists() thread map[string][]int {
	return spawn lists()
}

fn start_nested() thread [][]string {
	return spawn nested()
}

fn start_fixed() thread [2]int {
	return spawn fixed()
}

fn main() {
	a := start_ints()
	println(a.wait())
	b := start_items()
	println(b.wait()[0].n)
	c := start_counts()
	println(c.wait())
	d := start_lists()
	println(d.wait())
	e := start_nested()
	println(e.wait())
	f := start_fixed()
	println(f.wait())
}
