type Row = [2]int

fn main() {
	mut items := map[string]Row{}
	items['a'] = Row([1, 2]!)
	for n in items['a'] {
		println(n)
	}
}
