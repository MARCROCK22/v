type Items = []map[string]int

fn main() {
	mut a := Items([{'k': 1}])
	println(a.last()['k'] + 1)
}
