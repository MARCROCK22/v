import shapes

struct Dog {}

fn (d Dog) name() string {
	return 'dog'
}

fn main() {
	shapes.run(Dog{}, 5)
}
