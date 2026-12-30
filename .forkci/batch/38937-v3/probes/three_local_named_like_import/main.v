import m




fn main() {
	lib := "loc"
	z := 1
	println(m.Box{}.s())
	println([]m.Box{len: 1}[0].s())
	println(map[string]m.Box{}["x"].s())
	println("${lib} ${z}")
}
