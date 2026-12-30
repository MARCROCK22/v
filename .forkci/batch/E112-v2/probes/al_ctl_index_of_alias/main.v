type Ints = []int
type Table = map[string]int

struct Host {
	ints  Ints
	table Table
}

fn main() {
	h := Host{
		ints:  Ints([4, 5])
		table: Table({
			'a': 6
		})
	}
	i := 1
	a := h.ints[i]
	b := h.table['a']
	println('${a} ${b}')
}
