type Cb = fn () int

type Step = Cb | int

fn (s Step) tag[T](x T) string {
	return if s is int { 'int ${s}:${x}' } else { 'fn:${x}' }
}

fn main() {
	s := Step(4)
	f := s.tag[int]
	println(f(5))
}
