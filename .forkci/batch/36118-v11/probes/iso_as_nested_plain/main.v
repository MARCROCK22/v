struct Bound[T] {
	proto T
}

struct Free {
	n int
}

type Act = Bound[Bound[int]] | Free

fn main() {
	s := Act(Bound[Bound[int]]{
		proto: Bound[int]{
			proto: 7
		}
	})
	b := s as Bound[Bound[int]]
	println(b.proto.proto)
}
