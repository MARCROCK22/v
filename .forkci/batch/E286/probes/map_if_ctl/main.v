pub struct G[T] {
pub mut:
	b map[string]T
}

fn main() {
	g := G{
		b: if arguments().len > 0 {
			{
				'a': 3
			}
		} else {
			{
				'a': 4
			}
		}
	}
	println(g.b['a'])
}
