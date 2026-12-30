type Val = int | string

struct Own {
	name Val = 5
}

fn main() {
	x := match Own{}.name {
		int { 'int' }
		string { 'string' }
	}
	println(x)
	println(Own{}.name)
}
