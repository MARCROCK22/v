import m
import other as lib

fn use() int {
	return lib.size
}

fn main() {
	println(m.Box{}.s())
	println([]m.Box{len: 1}[0].s())
	println(map[string]m.Box{}["x"].s())
}
