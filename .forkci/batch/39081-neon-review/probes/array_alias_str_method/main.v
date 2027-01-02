type Ids = []int

fn (i Ids) str() string {
	return 'Ids:${i.len}'
}

type Fix = [2]int

fn (f Fix) str() string {
	return 'Fix:${f[0]},${f[1]}'
}

type Dict = map[string]int

fn (d Dict) str() string {
	return 'Dict:${d.len}'
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(same(Ids([1, 2])))
	println(same(Ids([1, 2])).str())
	println(same(Fix([3, 4]!)))
	println(same(Fix([3, 4]!)).str())
	println(same(Dict({
		'a': 5
	})))
	println(same(Dict({
		'a': 5
	})).str())
}
