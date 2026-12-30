import mid
import other

fn main() {
	println(other.f())
	println(other.Box[string]{}.l)
	list := []other.Box[int]{len: 1}
	println(list[0].l)
	println(mid.text() is string)
}
