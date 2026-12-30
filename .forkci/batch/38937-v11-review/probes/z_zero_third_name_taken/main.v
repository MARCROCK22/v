import m
import other as dep

fn main() {
	println(m.Box{}.v.is_empty())
	println(dep.Circle{}.z)
}
