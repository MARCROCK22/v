type Items = []int
fn (i Items) last() string {
	return 'own'
}

fn (i Items) total() int {
	return 7
}

fn main() {
	a := Items([1, 2])
	println(a.last() + '!')
	println(a.first() + 1)
	println(a.total() + 1)
}
