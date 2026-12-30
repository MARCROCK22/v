const a = [1, 2].map(it * 2) == [2, 4]
const b = [1, 2].map(it * 2).len + 1
const c = 4 in [1, 2].map(it * 2)

fn main() {
	println(a)
	println(b)
	println(c)
}
