import json2

type Label = string

struct User {
	id   Label
	tags []Label
}

fn main() {
	text := json2.encode(User{
		id:   Label('a')
		tags: [Label('b'), Label('c')]
	})
	println(text)
	user := json2.decode[User](text)!
	println('${string(user.id)} ${user.tags.len}')
	println(json2.encode(Label('d')))
}
