struct H {
	cbs []fn (int) int
}

fn inc(x int) int {
	return x + 1
}

@[noalloc: strict]
fn total(h H) int {
	return h.cbs[0](5)
}

fn main() {
	println(total(H{
		cbs: [inc]
	}))
}
