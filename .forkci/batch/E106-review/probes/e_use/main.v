const x = [[1, 2].map(it * 2)]

fn main() {
	println(x[0][0] + 'a')
	println(x[0][0].nothing)
	s := x[0].join(',')
	println(s)
}
