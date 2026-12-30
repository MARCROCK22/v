type Table = map[string]int

const table = Table({
	'a': 1
})

fn yes() bool {
	return true
}

fn main() {
	x := if yes() {
		mut n := 0
		for i in 0 .. 4 {
			n += table['z'] or { 2 }
		}
		n
	} else {
		0
	}
	println(x)
}
