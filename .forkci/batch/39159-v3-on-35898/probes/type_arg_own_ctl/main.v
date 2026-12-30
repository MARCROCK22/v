import maker
import other

struct Case[T] {
	q T
	n string = 'm'
}

fn main() {
	b := other.make[Case[int]]()
	println('${b.q} ${b.n}')
	println(other.own())
	println(maker.get())
}
