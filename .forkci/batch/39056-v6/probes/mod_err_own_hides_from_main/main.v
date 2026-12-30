import shapes

fn main() {
	u := shapes.User{
		Host: shapes.Host{8}
	}
	println(shapes.run(u, 5))
}
