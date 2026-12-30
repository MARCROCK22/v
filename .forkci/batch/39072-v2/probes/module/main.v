import m

fn main() {
	a := m.Items([m.Item{1}, m.Item{2}])
	println(a.last().size + 1)
	println(a.total() + 1)
	println(a.clone()[0].size + 1)
	t := m.Table({'k': 1})
	println(t.keys()[0] + '!')
	println(t.values()[0] + 1)
}
