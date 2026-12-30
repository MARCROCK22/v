const x = [[[1, 2], [3]].map(it.map('${it}').join('-'))]

fn main() {
	println(x)
}
