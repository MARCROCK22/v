import toml
import x.json2

type Any = json2.Any | int

fn main() {
	j := json2.decode[json2.Any]('{"a": [1, "x"]}') or { panic(err) }
	println(j.as_map()['a'] or { panic('a') })
	t := toml.parse_text('a = [1, "x"]') or { panic(err) }
	println(t.value('a').array().len)
	b := Any(json2.Any(true))
	println(b is json2.Any)
	if b is json2.Any {
		println(b.str())
	}
}
