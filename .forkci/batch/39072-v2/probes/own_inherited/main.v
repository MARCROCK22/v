type Items = []int
type More = Items

fn (i Items) last() string {
	return 'own'
}

fn main() {
	a := More([1, 2])
	println(a.last() + '!')
}
