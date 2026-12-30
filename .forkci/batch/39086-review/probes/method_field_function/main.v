struct Runner[T] {
	f fn (T) []T = unsafe { nil }
}

fn (r Runner[T]) both(x T) []T {
	t := spawn r.f(x)
	return t.wait()
}

fn main() {
	r := Runner[int]{
		f: fn (x int) []int {
			return [x, x]
		}
	}
	println(r.both(1))
	s := Runner[string]{
		f: fn (x string) []string {
			return [x, x]
		}
	}
	println(s.both('s'))
}
