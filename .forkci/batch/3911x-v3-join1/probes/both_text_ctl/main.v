import mid

struct Own {
	name string = 'a'
}

fn main() {
	println(Own{}.name + '!')
	println(mid.Own{}.name + '!')
}
