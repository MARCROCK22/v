import m

const x = [[1, 2].map(m.Item{'x', it})]

fn main() {
	println(x[0][1].size + 1)
	println(x[0][1].text())
	println(typeof(x).name)
}
