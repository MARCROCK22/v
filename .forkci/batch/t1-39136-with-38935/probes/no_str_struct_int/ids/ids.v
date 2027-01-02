module ids

pub type Id = int

struct Box {
	id Id
}

pub fn show() {
	println(Box{
		id: Id(7)
	})
}
