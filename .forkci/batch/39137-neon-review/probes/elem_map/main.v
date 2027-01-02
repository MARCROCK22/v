fn make_maps() [2]map[string]int {
	return [{
		'a': 1
	}, {
		'b': 2
	}]!
}

const maps = make_maps()

fn main() {
	println('${maps}')
	println(maps.str())
}
