import answers
import crypto.sha256
import encoding.csv
import math.big
import net.http
import os
import regex
import time
import toml

fn main() {
	println(sha256.hexhash('a')[..4])
	println(os.file_name('a/b'))
	println(big.integer_from_int(3) + big.integer_from_int(4))
	println(http.Status.ok.int())
	println(time.unix(0).year)
	re := regex.regex_opt('a') or { panic(err) }
	println(re.matches_string('a'))
	doc := toml.parse_text('x = 5') or { panic(err) }
	println(doc.value('x').int())
	_ = csv.new_reader('a,b')
	println(answers.answer())
}
