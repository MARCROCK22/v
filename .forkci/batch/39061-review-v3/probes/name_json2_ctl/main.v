import x.json2
import near

struct Row {
	a int
	b string @[json: 'bee']
}

fn main() {
	row := json2.decode[Row]('{"a": 3, "bee": "x"}') or { panic(err) }
	println('${row.a} ${row.b} ${near.count()}')
	println(json2.encode(row))
	bad := json2.decode[Row]('{"a": }') or { Row{ a: 9 } }
	println(bad.a)
	any := json2.decode[json2.Any]('[1, "y"]') or { panic(err) }
	println(any.as_array().len)
}
