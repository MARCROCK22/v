struct Data {
	value int
}

fn (d &Data) get() int {
	return d.value
}

type DataRef = &Data

struct Outer {
	DataRef
}

fn main() {
	o := Outer{
		DataRef: &Data{
			value: 5
		}
	}
	println(o.get())
}
