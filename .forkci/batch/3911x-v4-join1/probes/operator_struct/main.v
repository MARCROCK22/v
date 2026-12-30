struct V {
	n int
}

fn (a V) + (b V) V {
	return V{a.n + b.n}
}

struct Own {
	name V = V{2}
}

fn main() {
	println((Own{}.name + V{1}).n)
}
