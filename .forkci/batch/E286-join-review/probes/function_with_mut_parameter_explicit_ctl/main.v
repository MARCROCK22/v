struct G[T] {
	b fn (mut T, int) = unsafe { nil }
}

struct Item {
mut:
	n int
}

fn change(mut i Item, n int) {
	i.n += n
}

fn main() {
	g := G[Item]{
		b: change
	}
	mut i := Item{1}
	g.b(mut i, 2)
	println(i.n)
}
