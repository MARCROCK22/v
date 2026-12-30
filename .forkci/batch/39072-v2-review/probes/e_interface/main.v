interface Animal {
	speak() string
}

struct Dog {}

fn (d Dog) speak() string {
	return 'wau'
}

type Zoo = []Animal

fn main() {
	zoo := Zoo([Animal(Dog{})])
	println(zoo.last().speak() + '!')
	println(zoo.first() is Dog)
}
