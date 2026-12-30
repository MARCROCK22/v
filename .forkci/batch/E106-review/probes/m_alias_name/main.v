import m as other

const x = [[1, 2].map(other.Item{'x', it})]

fn main() {
	println(x[0][1].size + 1)
}
