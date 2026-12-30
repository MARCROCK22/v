import json2

type Token = string

struct User {
	id   Token
	tags []Token
}

fn main() {
	text := json2.encode(User{
		id:   Token('a')
		tags: [Token('b'), Token('c')]
	})
	println(text)
	user := json2.decode[User](text)!
	println('${string(user.id)} ${user.tags.len}')
	println(json2.encode(Token('d')))
}
