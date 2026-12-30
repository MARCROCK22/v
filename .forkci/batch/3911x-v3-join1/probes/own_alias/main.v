struct Own {
	name int = 5
}

type Alias = Own

fn main() {
	println(Alias{}.name + 1)
}
