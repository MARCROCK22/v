struct Data {
	value int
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
	println(o.value)
}
