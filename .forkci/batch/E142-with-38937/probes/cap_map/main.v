struct Box {
	v fn (map[string]int) int = fn (ages map[string]int) int {
		f := fn [ages] (name string) int {
			return ages[name]
		}
		return f('b')
	}
}

fn main() {
	b := Box{}
	println(b.v({
		'a': 1
		'b': 5
	}))
}
