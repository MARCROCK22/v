struct Row {
	pair [2]int
	name string
}

const pairs = {
	'a': [1, 2]!
}

fn main() {
	x := Row{
		pair: pairs['z'] or { [3, 4]! }
		name: 'row'
	}
	println('${x.pair[0] + x.pair[1]} ${x.name}')
}
