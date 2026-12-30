import m { Item, make }

const x = [[1, 2].map(Item{'x', it})]
const y = [[1, 2].map(make)]
const z = [[1, 2].map(make(it))]

fn main() {
	println(x[0][1].size + 1)
	println(y[0][1].size + 1)
	println(z[0][1].size + 1)
}
