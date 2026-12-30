struct Foo {
	size int
}

type Handles = []voidptr

fn main() {
	foo := &Foo{4}
	mut handles := Handles([voidptr(foo)])
	unsafe {
		println((&Foo(handles.last())).size + 1)
		println(handles.first() == voidptr(foo))
		other := &Foo(handles.pop())
		println(other.size)
	}
}
