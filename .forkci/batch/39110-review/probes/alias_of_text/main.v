type Name = string

struct Own {
	name Name = 'a'
}

fn main() {
	println(Own{}.name + 'b')
	o := Own{}
	println(o.name + 'b')
	println('${Own{}.name}!')
}
