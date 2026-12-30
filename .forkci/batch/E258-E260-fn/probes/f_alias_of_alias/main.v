type Table = map[string]int

const table = Table({
	'a': 1
})

type Outer = Table

const outer = Outer(table)

fn main() {
	x := outer['z'] or { 7 }
	println(x)
}
