struct Bound[T] {
	proto T
}

struct Free {
	n int
}

type Act = Bound[Bound[int]] | Free

fn pick[S, T](s S, _ T) T {
	b := s as Bound[Bound[T]]
	return b.proto.proto
}

fn main() {
	println(pick(Act(Bound[Bound[int]]{ proto: Bound[int]{ proto: 7 } }), 1))
}
