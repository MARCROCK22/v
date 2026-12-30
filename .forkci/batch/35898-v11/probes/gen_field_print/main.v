import other
import value { Id }

struct G[T] {
	t T
	d Id
	l []Id
}

fn main() {
	other.touch()
	println(G[int]{
		t: 1
		d: 4
		l: [Id(5)]
	})
}
