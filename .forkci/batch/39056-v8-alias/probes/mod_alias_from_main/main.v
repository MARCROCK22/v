import shapes

fn run[A](a A) {
	u := shapes.Alias(shapes.User{})
	v := shapes.User{}
	f := u.tagged[A]
	g := v.tagged[A]
	println(f(a) + g(a))
}

fn main() {
	run(5)
}
