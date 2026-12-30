import other
import third

fn show_box() {
	println(other.box())
	println('${other.box()}')
	println(other.box().str())
}

fn show_twin_box() {
	println(other.twin_box())
	println('${other.twin_box()}')
	println(other.twin_box().str())
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(third.Box[int]{4})
	println(third.Box[string]{'x'}.str())
}
