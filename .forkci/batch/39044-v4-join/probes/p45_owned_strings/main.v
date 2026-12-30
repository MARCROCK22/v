struct Named {
mut:
	name string
	tags []string
}

fn run(mut n Named) string {
	old, more := n, 'b'.repeat(3)
	n.name = n.name + more
	n.tags << more.to_upper()
	return old.name + '|' + n.name + '|' + old.tags.len.str() + n.tags.len.str()
}

fn main() {
	mut n := Named{
		name: 'a'.repeat(3)
	}
	for _ in 0 .. 3 {
		println(run(mut n))
	}
	mut words := ['x'.repeat(2), 'y'.repeat(2)]
	for mut w in words {
		old, more := w, 'z'.repeat(2)
		w = w + more
		println(old + '|' + w)
	}
	println(words)
}
