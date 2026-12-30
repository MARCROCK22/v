import generics
import user

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(generics.Item{1}).n)
	println(user.run(5))
}
