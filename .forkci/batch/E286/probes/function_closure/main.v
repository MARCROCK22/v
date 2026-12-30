pub struct G[T] {
pub mut:
	b fn (T) T = unsafe { nil }
}

fn main() {
	step := 4
	g := G{
		b: fn [step] (x int) int {
			return x + step
		}
	}
	println(g.b(3))
}
