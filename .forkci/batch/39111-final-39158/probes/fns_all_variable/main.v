import mid
import other

fn main() {
	println(other.f())
	b := mid.wrap(3)
	l := [b, b]
	println(mid.all(l))
}
