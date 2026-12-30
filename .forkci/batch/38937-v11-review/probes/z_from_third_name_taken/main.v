import m
import other as dep

fn main() {
	println(int(m.Box{}.v))
	println(int(m.Box{}.w))
	println(dep.Circle{}.z)
}
