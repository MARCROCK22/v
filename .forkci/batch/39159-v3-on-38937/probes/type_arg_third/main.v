import maker
import other

struct Box[T] {
	q T
	n string = 'm'
}

fn main() {
	b := other.make[Box[int]]()
	println('${b.q} ${b.n}')
	println(other.own())
	println(maker.get())
}
