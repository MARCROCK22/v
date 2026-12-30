import m
import other as z

fn use() int {
	return z.size
}

fn main() {
	println(m.Box{}.s())
	println([]m.Box{len: 1}[0].s())
	println(map[string]m.Box{}["x"].s())
}
