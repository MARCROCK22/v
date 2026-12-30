@[translated]
module main

struct H {
	Run fn (i32) i32 = unsafe { nil }
}

fn tw(n i32) i32 {
	return n * 2
}

fn main() {
	c := H{
		Run: tw
	}
	println((c).Run(4))
}
