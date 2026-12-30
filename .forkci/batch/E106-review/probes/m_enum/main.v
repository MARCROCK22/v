import m

const x = [[1].map(m.Color.blue)]

fn main() {
	println(x)
	println(x[0][0] == .blue)
}
