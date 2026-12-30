type Pairs = map[string][2]int

const pairs = Pairs({
	'a': [1, 2]!
})

const x = pairs['z'] or { [3, 4]! }

fn main() {
	println(x)
}
