struct Item {
	v int
}

struct Job {
	t thread []Item
	u thread map[string]Item
}

fn items(n int) []Item {
	return [Item{n}]
}

fn named(n int) map[string]Item {
	return {
		'k': Item{n}
	}
}

fn main() {
	j := Job{
		t: spawn items(1)
		u: spawn named(2)
	}
	println(j.t.wait()[0].v)
	println(j.u.wait()['k'].v)
}
