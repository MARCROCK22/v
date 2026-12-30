type Items = []int
fn (i Items) clone() string {
	return 'own'
}

fn main() {
	a := Items([1, 2])
	println(a.clone() + '!')
}
