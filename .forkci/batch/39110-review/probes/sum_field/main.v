type V = int | string

struct Own {
	name V = 5
}

fn main() {
	x := match Own{}.name {
		int { 'int' }
		string { 'string' }
	}
	println(x)
	println(Own{}.name)
}
