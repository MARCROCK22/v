type Items = []int
type Table = map[string]Items

fn main() {
	t := Table({
		'a': Items([1, 2])
	})
	println(t.values()[0].last() + 1)
	println(t.values().last().last() + 1)
	println(t['a'].last() + 1)
	println(t.clone()['a'].first() + 1)
}
