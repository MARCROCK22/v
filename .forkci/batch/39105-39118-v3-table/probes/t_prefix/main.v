struct Counter {
mut:
	lengths   int
	functions int
}

fn (mut c Counter) check(name string, constant int, by_name int, in_text int, stored int, stored_length int) {
	if constant == by_name && constant == in_text && stored == stored_length {
		return
	}
	c.lengths++
	if c.lengths < 8 {
		println('${name}: constant ${constant}, lengths ${by_name} ${in_text}, stored ${stored}, its length ${stored_length}')
	}
}

fn (mut c Counter) compare(name string, constant int, function int) {
	if constant == function {
		return
	}
	c.functions++
	if c.functions < 8 {
		eprintln('function: ${name}: constant ${constant}, function ${function}')
	}
}

const i8_a = i8(-100)
const i8_b = i8(127)
const u8_a = u8(200)
const u8_b = u8(7)
const i16_a = i16(-32000)
const i16_b = i16(30)
const u16_a = u16(65200)
const u16_b = u16(8384)
const i32_a = i32(-300)
const i32_b = i32(2147483000)
const u32_a = u32(4294967000)
const u32_b = u32(9)
const i64_a = i64(70000)
const i64_b = i64(-5000000000)
const u64_a = u64(5000000000)
const u64_b = u64(3)
const int_a = int(5)
const int_b = int(-77)
const lit_a = 300
const lit_b = -7
const sum_a = 2 + 3
const sum_b = 40 - 50
const rune_a = rune(97)
const rune_b = rune(9731)
const usize_a = usize(12)
const usize_b = usize(5000000000)
const isize_a = isize(-12)
const isize_b = isize(90)
const char_a = `a`
const char_b = `z`
const size_a = sizeof(u16)
const size_b = sizeof(u64)

const copy0 = -i8_a // #0
const size0 = (int(-i8_a) & 1023) + 1 // #0
const stored0 = (int(copy0) & 1023) + 1 // #0
fn value_0() int { return (int(-i8_a) & 1023) + 1 } // #0
fn from_copy_0() int { return (int(copy0) & 1023) + 1 } // #0
const copy1 = -i8_b // #1
const size1 = (int(-i8_b) & 1023) + 1 // #1
const stored1 = (int(copy1) & 1023) + 1 // #1
fn value_1() int { return (int(-i8_b) & 1023) + 1 } // #1
fn from_copy_1() int { return (int(copy1) & 1023) + 1 } // #1
const copy2 = -u8_a // #2
const size2 = (int(-u8_a) & 1023) + 1 // #2
const stored2 = (int(copy2) & 1023) + 1 // #2
fn value_2() int { return (int(-u8_a) & 1023) + 1 } // #2
fn from_copy_2() int { return (int(copy2) & 1023) + 1 } // #2
const copy3 = -u8_b // #3
const size3 = (int(-u8_b) & 1023) + 1 // #3
const stored3 = (int(copy3) & 1023) + 1 // #3
fn value_3() int { return (int(-u8_b) & 1023) + 1 } // #3
fn from_copy_3() int { return (int(copy3) & 1023) + 1 } // #3
const copy4 = -i16_a // #4
const size4 = (int(-i16_a) & 1023) + 1 // #4
const stored4 = (int(copy4) & 1023) + 1 // #4
fn value_4() int { return (int(-i16_a) & 1023) + 1 } // #4
fn from_copy_4() int { return (int(copy4) & 1023) + 1 } // #4
const copy5 = -i16_b // #5
const size5 = (int(-i16_b) & 1023) + 1 // #5
const stored5 = (int(copy5) & 1023) + 1 // #5
fn value_5() int { return (int(-i16_b) & 1023) + 1 } // #5
fn from_copy_5() int { return (int(copy5) & 1023) + 1 } // #5
const copy6 = -u16_a // #6
const size6 = (int(-u16_a) & 1023) + 1 // #6
const stored6 = (int(copy6) & 1023) + 1 // #6
fn value_6() int { return (int(-u16_a) & 1023) + 1 } // #6
fn from_copy_6() int { return (int(copy6) & 1023) + 1 } // #6
const copy7 = -u16_b // #7
const size7 = (int(-u16_b) & 1023) + 1 // #7
const stored7 = (int(copy7) & 1023) + 1 // #7
fn value_7() int { return (int(-u16_b) & 1023) + 1 } // #7
fn from_copy_7() int { return (int(copy7) & 1023) + 1 } // #7
const copy8 = -i32_a // #8
const size8 = (int(-i32_a) & 1023) + 1 // #8
const stored8 = (int(copy8) & 1023) + 1 // #8
fn value_8() int { return (int(-i32_a) & 1023) + 1 } // #8
fn from_copy_8() int { return (int(copy8) & 1023) + 1 } // #8
const copy9 = -i32_b // #9
const size9 = (int(-i32_b) & 1023) + 1 // #9
const stored9 = (int(copy9) & 1023) + 1 // #9
fn value_9() int { return (int(-i32_b) & 1023) + 1 } // #9
fn from_copy_9() int { return (int(copy9) & 1023) + 1 } // #9
const copy10 = -u32_a // #10
const size10 = (int(-u32_a) & 1023) + 1 // #10
const stored10 = (int(copy10) & 1023) + 1 // #10
fn value_10() int { return (int(-u32_a) & 1023) + 1 } // #10
fn from_copy_10() int { return (int(copy10) & 1023) + 1 } // #10
const copy11 = -u32_b // #11
const size11 = (int(-u32_b) & 1023) + 1 // #11
const stored11 = (int(copy11) & 1023) + 1 // #11
fn value_11() int { return (int(-u32_b) & 1023) + 1 } // #11
fn from_copy_11() int { return (int(copy11) & 1023) + 1 } // #11
const copy12 = -i64_a // #12
const size12 = (int(-i64_a) & 1023) + 1 // #12
const stored12 = (int(copy12) & 1023) + 1 // #12
fn value_12() int { return (int(-i64_a) & 1023) + 1 } // #12
fn from_copy_12() int { return (int(copy12) & 1023) + 1 } // #12
const copy13 = -i64_b // #13
const size13 = (int(-i64_b) & 1023) + 1 // #13
const stored13 = (int(copy13) & 1023) + 1 // #13
fn value_13() int { return (int(-i64_b) & 1023) + 1 } // #13
fn from_copy_13() int { return (int(copy13) & 1023) + 1 } // #13
const copy14 = -u64_a // #14
const size14 = (int(-u64_a) & 1023) + 1 // #14
const stored14 = (int(copy14) & 1023) + 1 // #14
fn value_14() int { return (int(-u64_a) & 1023) + 1 } // #14
fn from_copy_14() int { return (int(copy14) & 1023) + 1 } // #14
const copy15 = -u64_b // #15
const size15 = (int(-u64_b) & 1023) + 1 // #15
const stored15 = (int(copy15) & 1023) + 1 // #15
fn value_15() int { return (int(-u64_b) & 1023) + 1 } // #15
fn from_copy_15() int { return (int(copy15) & 1023) + 1 } // #15
const copy16 = -int_a // #16
const size16 = (int(-int_a) & 1023) + 1 // #16
const stored16 = (int(copy16) & 1023) + 1 // #16
fn value_16() int { return (int(-int_a) & 1023) + 1 } // #16
fn from_copy_16() int { return (int(copy16) & 1023) + 1 } // #16
const copy17 = -int_b // #17
const size17 = (int(-int_b) & 1023) + 1 // #17
const stored17 = (int(copy17) & 1023) + 1 // #17
fn value_17() int { return (int(-int_b) & 1023) + 1 } // #17
fn from_copy_17() int { return (int(copy17) & 1023) + 1 } // #17
const copy18 = -lit_a // #18
const size18 = (int(-lit_a) & 1023) + 1 // #18
const stored18 = (int(copy18) & 1023) + 1 // #18
fn value_18() int { return (int(-lit_a) & 1023) + 1 } // #18
fn from_copy_18() int { return (int(copy18) & 1023) + 1 } // #18
const copy19 = -lit_b // #19
const size19 = (int(-lit_b) & 1023) + 1 // #19
const stored19 = (int(copy19) & 1023) + 1 // #19
fn value_19() int { return (int(-lit_b) & 1023) + 1 } // #19
fn from_copy_19() int { return (int(copy19) & 1023) + 1 } // #19
const copy20 = -sum_a // #20
const size20 = (int(-sum_a) & 1023) + 1 // #20
const stored20 = (int(copy20) & 1023) + 1 // #20
fn value_20() int { return (int(-sum_a) & 1023) + 1 } // #20
fn from_copy_20() int { return (int(copy20) & 1023) + 1 } // #20
const copy21 = -sum_b // #21
const size21 = (int(-sum_b) & 1023) + 1 // #21
const stored21 = (int(copy21) & 1023) + 1 // #21
fn value_21() int { return (int(-sum_b) & 1023) + 1 } // #21
fn from_copy_21() int { return (int(copy21) & 1023) + 1 } // #21
const copy22 = -rune_a // #22
const size22 = (int(-rune_a) & 1023) + 1 // #22
const stored22 = (int(copy22) & 1023) + 1 // #22
fn value_22() int { return (int(-rune_a) & 1023) + 1 } // #22
fn from_copy_22() int { return (int(copy22) & 1023) + 1 } // #22
const copy23 = -rune_b // #23
const size23 = (int(-rune_b) & 1023) + 1 // #23
const stored23 = (int(copy23) & 1023) + 1 // #23
fn value_23() int { return (int(-rune_b) & 1023) + 1 } // #23
fn from_copy_23() int { return (int(copy23) & 1023) + 1 } // #23
const copy24 = -usize_a // #24
const size24 = (int(-usize_a) & 1023) + 1 // #24
const stored24 = (int(copy24) & 1023) + 1 // #24
fn value_24() int { return (int(-usize_a) & 1023) + 1 } // #24
fn from_copy_24() int { return (int(copy24) & 1023) + 1 } // #24
const copy25 = -usize_b // #25
const size25 = (int(-usize_b) & 1023) + 1 // #25
const stored25 = (int(copy25) & 1023) + 1 // #25
fn value_25() int { return (int(-usize_b) & 1023) + 1 } // #25
fn from_copy_25() int { return (int(copy25) & 1023) + 1 } // #25
const copy26 = -isize_a // #26
const size26 = (int(-isize_a) & 1023) + 1 // #26
const stored26 = (int(copy26) & 1023) + 1 // #26
fn value_26() int { return (int(-isize_a) & 1023) + 1 } // #26
fn from_copy_26() int { return (int(copy26) & 1023) + 1 } // #26
const copy27 = -isize_b // #27
const size27 = (int(-isize_b) & 1023) + 1 // #27
const stored27 = (int(copy27) & 1023) + 1 // #27
fn value_27() int { return (int(-isize_b) & 1023) + 1 } // #27
fn from_copy_27() int { return (int(copy27) & 1023) + 1 } // #27
const copy28 = -char_a // #28
const size28 = (int(-char_a) & 1023) + 1 // #28
const stored28 = (int(copy28) & 1023) + 1 // #28
fn value_28() int { return (int(-char_a) & 1023) + 1 } // #28
fn from_copy_28() int { return (int(copy28) & 1023) + 1 } // #28
const copy29 = -char_b // #29
const size29 = (int(-char_b) & 1023) + 1 // #29
const stored29 = (int(copy29) & 1023) + 1 // #29
fn value_29() int { return (int(-char_b) & 1023) + 1 } // #29
fn from_copy_29() int { return (int(copy29) & 1023) + 1 } // #29
const copy30 = -size_a // #30
const size30 = (int(-size_a) & 1023) + 1 // #30
const stored30 = (int(copy30) & 1023) + 1 // #30
fn value_30() int { return (int(-size_a) & 1023) + 1 } // #30
fn from_copy_30() int { return (int(copy30) & 1023) + 1 } // #30
const copy31 = -size_b // #31
const size31 = (int(-size_b) & 1023) + 1 // #31
const stored31 = (int(copy31) & 1023) + 1 // #31
fn value_31() int { return (int(-size_b) & 1023) + 1 } // #31
fn from_copy_31() int { return (int(copy31) & 1023) + 1 } // #31
const copy32 = ~i8_a // #32
const size32 = (int(~i8_a) & 1023) + 1 // #32
const stored32 = (int(copy32) & 1023) + 1 // #32
fn value_32() int { return (int(~i8_a) & 1023) + 1 } // #32
fn from_copy_32() int { return (int(copy32) & 1023) + 1 } // #32
const copy33 = ~i8_b // #33
const size33 = (int(~i8_b) & 1023) + 1 // #33
const stored33 = (int(copy33) & 1023) + 1 // #33
fn value_33() int { return (int(~i8_b) & 1023) + 1 } // #33
fn from_copy_33() int { return (int(copy33) & 1023) + 1 } // #33
const copy34 = ~u8_a // #34
const size34 = (int(~u8_a) & 1023) + 1 // #34
const stored34 = (int(copy34) & 1023) + 1 // #34
fn value_34() int { return (int(~u8_a) & 1023) + 1 } // #34
fn from_copy_34() int { return (int(copy34) & 1023) + 1 } // #34
const copy35 = ~u8_b // #35
const size35 = (int(~u8_b) & 1023) + 1 // #35
const stored35 = (int(copy35) & 1023) + 1 // #35
fn value_35() int { return (int(~u8_b) & 1023) + 1 } // #35
fn from_copy_35() int { return (int(copy35) & 1023) + 1 } // #35
const copy36 = ~i16_a // #36
const size36 = (int(~i16_a) & 1023) + 1 // #36
const stored36 = (int(copy36) & 1023) + 1 // #36
fn value_36() int { return (int(~i16_a) & 1023) + 1 } // #36
fn from_copy_36() int { return (int(copy36) & 1023) + 1 } // #36
const copy37 = ~i16_b // #37
const size37 = (int(~i16_b) & 1023) + 1 // #37
const stored37 = (int(copy37) & 1023) + 1 // #37
fn value_37() int { return (int(~i16_b) & 1023) + 1 } // #37
fn from_copy_37() int { return (int(copy37) & 1023) + 1 } // #37
const copy38 = ~u16_a // #38
const size38 = (int(~u16_a) & 1023) + 1 // #38
const stored38 = (int(copy38) & 1023) + 1 // #38
fn value_38() int { return (int(~u16_a) & 1023) + 1 } // #38
fn from_copy_38() int { return (int(copy38) & 1023) + 1 } // #38
const copy39 = ~u16_b // #39
const size39 = (int(~u16_b) & 1023) + 1 // #39
const stored39 = (int(copy39) & 1023) + 1 // #39
fn value_39() int { return (int(~u16_b) & 1023) + 1 } // #39
fn from_copy_39() int { return (int(copy39) & 1023) + 1 } // #39
const copy40 = ~i32_a // #40
const size40 = (int(~i32_a) & 1023) + 1 // #40
const stored40 = (int(copy40) & 1023) + 1 // #40
fn value_40() int { return (int(~i32_a) & 1023) + 1 } // #40
fn from_copy_40() int { return (int(copy40) & 1023) + 1 } // #40
const copy41 = ~i32_b // #41
const size41 = (int(~i32_b) & 1023) + 1 // #41
const stored41 = (int(copy41) & 1023) + 1 // #41
fn value_41() int { return (int(~i32_b) & 1023) + 1 } // #41
fn from_copy_41() int { return (int(copy41) & 1023) + 1 } // #41
const copy42 = ~u32_a // #42
const size42 = (int(~u32_a) & 1023) + 1 // #42
const stored42 = (int(copy42) & 1023) + 1 // #42
fn value_42() int { return (int(~u32_a) & 1023) + 1 } // #42
fn from_copy_42() int { return (int(copy42) & 1023) + 1 } // #42
const copy43 = ~u32_b // #43
const size43 = (int(~u32_b) & 1023) + 1 // #43
const stored43 = (int(copy43) & 1023) + 1 // #43
fn value_43() int { return (int(~u32_b) & 1023) + 1 } // #43
fn from_copy_43() int { return (int(copy43) & 1023) + 1 } // #43
const copy44 = ~i64_a // #44
const size44 = (int(~i64_a) & 1023) + 1 // #44
const stored44 = (int(copy44) & 1023) + 1 // #44
fn value_44() int { return (int(~i64_a) & 1023) + 1 } // #44
fn from_copy_44() int { return (int(copy44) & 1023) + 1 } // #44
const copy45 = ~i64_b // #45
const size45 = (int(~i64_b) & 1023) + 1 // #45
const stored45 = (int(copy45) & 1023) + 1 // #45
fn value_45() int { return (int(~i64_b) & 1023) + 1 } // #45
fn from_copy_45() int { return (int(copy45) & 1023) + 1 } // #45
const copy46 = ~u64_a // #46
const size46 = (int(~u64_a) & 1023) + 1 // #46
const stored46 = (int(copy46) & 1023) + 1 // #46
fn value_46() int { return (int(~u64_a) & 1023) + 1 } // #46
fn from_copy_46() int { return (int(copy46) & 1023) + 1 } // #46
const copy47 = ~u64_b // #47
const size47 = (int(~u64_b) & 1023) + 1 // #47
const stored47 = (int(copy47) & 1023) + 1 // #47
fn value_47() int { return (int(~u64_b) & 1023) + 1 } // #47
fn from_copy_47() int { return (int(copy47) & 1023) + 1 } // #47
const copy48 = ~int_a // #48
const size48 = (int(~int_a) & 1023) + 1 // #48
const stored48 = (int(copy48) & 1023) + 1 // #48
fn value_48() int { return (int(~int_a) & 1023) + 1 } // #48
fn from_copy_48() int { return (int(copy48) & 1023) + 1 } // #48
const copy49 = ~int_b // #49
const size49 = (int(~int_b) & 1023) + 1 // #49
const stored49 = (int(copy49) & 1023) + 1 // #49
fn value_49() int { return (int(~int_b) & 1023) + 1 } // #49
fn from_copy_49() int { return (int(copy49) & 1023) + 1 } // #49
const copy50 = ~lit_a // #50
const size50 = (int(~lit_a) & 1023) + 1 // #50
const stored50 = (int(copy50) & 1023) + 1 // #50
fn value_50() int { return (int(~lit_a) & 1023) + 1 } // #50
fn from_copy_50() int { return (int(copy50) & 1023) + 1 } // #50
const copy51 = ~lit_b // #51
const size51 = (int(~lit_b) & 1023) + 1 // #51
const stored51 = (int(copy51) & 1023) + 1 // #51
fn value_51() int { return (int(~lit_b) & 1023) + 1 } // #51
fn from_copy_51() int { return (int(copy51) & 1023) + 1 } // #51
const copy52 = ~sum_a // #52
const size52 = (int(~sum_a) & 1023) + 1 // #52
const stored52 = (int(copy52) & 1023) + 1 // #52
fn value_52() int { return (int(~sum_a) & 1023) + 1 } // #52
fn from_copy_52() int { return (int(copy52) & 1023) + 1 } // #52
const copy53 = ~sum_b // #53
const size53 = (int(~sum_b) & 1023) + 1 // #53
const stored53 = (int(copy53) & 1023) + 1 // #53
fn value_53() int { return (int(~sum_b) & 1023) + 1 } // #53
fn from_copy_53() int { return (int(copy53) & 1023) + 1 } // #53
const copy54 = ~rune_a // #54
const size54 = (int(~rune_a) & 1023) + 1 // #54
const stored54 = (int(copy54) & 1023) + 1 // #54
fn value_54() int { return (int(~rune_a) & 1023) + 1 } // #54
fn from_copy_54() int { return (int(copy54) & 1023) + 1 } // #54
const copy55 = ~rune_b // #55
const size55 = (int(~rune_b) & 1023) + 1 // #55
const stored55 = (int(copy55) & 1023) + 1 // #55
fn value_55() int { return (int(~rune_b) & 1023) + 1 } // #55
fn from_copy_55() int { return (int(copy55) & 1023) + 1 } // #55
const copy56 = ~usize_a // #56
const size56 = (int(~usize_a) & 1023) + 1 // #56
const stored56 = (int(copy56) & 1023) + 1 // #56
fn value_56() int { return (int(~usize_a) & 1023) + 1 } // #56
fn from_copy_56() int { return (int(copy56) & 1023) + 1 } // #56
const copy57 = ~usize_b // #57
const size57 = (int(~usize_b) & 1023) + 1 // #57
const stored57 = (int(copy57) & 1023) + 1 // #57
fn value_57() int { return (int(~usize_b) & 1023) + 1 } // #57
fn from_copy_57() int { return (int(copy57) & 1023) + 1 } // #57
const copy58 = ~isize_a // #58
const size58 = (int(~isize_a) & 1023) + 1 // #58
const stored58 = (int(copy58) & 1023) + 1 // #58
fn value_58() int { return (int(~isize_a) & 1023) + 1 } // #58
fn from_copy_58() int { return (int(copy58) & 1023) + 1 } // #58
const copy59 = ~isize_b // #59
const size59 = (int(~isize_b) & 1023) + 1 // #59
const stored59 = (int(copy59) & 1023) + 1 // #59
fn value_59() int { return (int(~isize_b) & 1023) + 1 } // #59
fn from_copy_59() int { return (int(copy59) & 1023) + 1 } // #59
const copy60 = ~char_a // #60
const size60 = (int(~char_a) & 1023) + 1 // #60
const stored60 = (int(copy60) & 1023) + 1 // #60
fn value_60() int { return (int(~char_a) & 1023) + 1 } // #60
fn from_copy_60() int { return (int(copy60) & 1023) + 1 } // #60
const copy61 = ~char_b // #61
const size61 = (int(~char_b) & 1023) + 1 // #61
const stored61 = (int(copy61) & 1023) + 1 // #61
fn value_61() int { return (int(~char_b) & 1023) + 1 } // #61
fn from_copy_61() int { return (int(copy61) & 1023) + 1 } // #61
const copy62 = ~size_a // #62
const size62 = (int(~size_a) & 1023) + 1 // #62
const stored62 = (int(copy62) & 1023) + 1 // #62
fn value_62() int { return (int(~size_a) & 1023) + 1 } // #62
fn from_copy_62() int { return (int(copy62) & 1023) + 1 } // #62
const copy63 = ~size_b // #63
const size63 = (int(~size_b) & 1023) + 1 // #63
const stored63 = (int(copy63) & 1023) + 1 // #63
fn value_63() int { return (int(~size_b) & 1023) + 1 } // #63
fn from_copy_63() int { return (int(copy63) & 1023) + 1 } // #63
const copy64 = -(i8_a + i8_b) // #64
const size64 = (int(-(i8_a + i8_b)) & 1023) + 1 // #64
const stored64 = (int(copy64) & 1023) + 1 // #64
fn value_64() int { return (int(-(i8_a + i8_b)) & 1023) + 1 } // #64
fn from_copy_64() int { return (int(copy64) & 1023) + 1 } // #64
const copy65 = -(i8_a + u8_b) // #65
const size65 = (int(-(i8_a + u8_b)) & 1023) + 1 // #65
const stored65 = (int(copy65) & 1023) + 1 // #65
fn value_65() int { return (int(-(i8_a + u8_b)) & 1023) + 1 } // #65
fn from_copy_65() int { return (int(copy65) & 1023) + 1 } // #65
const copy66 = -(i8_a + i16_b) // #66
const size66 = (int(-(i8_a + i16_b)) & 1023) + 1 // #66
const stored66 = (int(copy66) & 1023) + 1 // #66
fn value_66() int { return (int(-(i8_a + i16_b)) & 1023) + 1 } // #66
fn from_copy_66() int { return (int(copy66) & 1023) + 1 } // #66
const copy67 = -(i8_a + u32_b) // #67
const size67 = (int(-(i8_a + u32_b)) & 1023) + 1 // #67
const stored67 = (int(copy67) & 1023) + 1 // #67
fn value_67() int { return (int(-(i8_a + u32_b)) & 1023) + 1 } // #67
fn from_copy_67() int { return (int(copy67) & 1023) + 1 } // #67
const copy68 = -(i8_a + lit_b) // #68
const size68 = (int(-(i8_a + lit_b)) & 1023) + 1 // #68
const stored68 = (int(copy68) & 1023) + 1 // #68
fn value_68() int { return (int(-(i8_a + lit_b)) & 1023) + 1 } // #68
fn from_copy_68() int { return (int(copy68) & 1023) + 1 } // #68
const copy69 = -(u8_a + i8_b) // #69
const size69 = (int(-(u8_a + i8_b)) & 1023) + 1 // #69
const stored69 = (int(copy69) & 1023) + 1 // #69
fn value_69() int { return (int(-(u8_a + i8_b)) & 1023) + 1 } // #69
fn from_copy_69() int { return (int(copy69) & 1023) + 1 } // #69
const copy70 = -(u8_a + u8_b) // #70
const size70 = (int(-(u8_a + u8_b)) & 1023) + 1 // #70
const stored70 = (int(copy70) & 1023) + 1 // #70
fn value_70() int { return (int(-(u8_a + u8_b)) & 1023) + 1 } // #70
fn from_copy_70() int { return (int(copy70) & 1023) + 1 } // #70
const copy71 = -(u8_a + i16_b) // #71
const size71 = (int(-(u8_a + i16_b)) & 1023) + 1 // #71
const stored71 = (int(copy71) & 1023) + 1 // #71
fn value_71() int { return (int(-(u8_a + i16_b)) & 1023) + 1 } // #71
fn from_copy_71() int { return (int(copy71) & 1023) + 1 } // #71
const copy72 = -(u8_a + u32_b) // #72
const size72 = (int(-(u8_a + u32_b)) & 1023) + 1 // #72
const stored72 = (int(copy72) & 1023) + 1 // #72
fn value_72() int { return (int(-(u8_a + u32_b)) & 1023) + 1 } // #72
fn from_copy_72() int { return (int(copy72) & 1023) + 1 } // #72
const copy73 = -(u8_a + lit_b) // #73
const size73 = (int(-(u8_a + lit_b)) & 1023) + 1 // #73
const stored73 = (int(copy73) & 1023) + 1 // #73
fn value_73() int { return (int(-(u8_a + lit_b)) & 1023) + 1 } // #73
fn from_copy_73() int { return (int(copy73) & 1023) + 1 } // #73
const copy74 = -(u16_a + i8_b) // #74
const size74 = (int(-(u16_a + i8_b)) & 1023) + 1 // #74
const stored74 = (int(copy74) & 1023) + 1 // #74
fn value_74() int { return (int(-(u16_a + i8_b)) & 1023) + 1 } // #74
fn from_copy_74() int { return (int(copy74) & 1023) + 1 } // #74
const copy75 = -(u16_a + u8_b) // #75
const size75 = (int(-(u16_a + u8_b)) & 1023) + 1 // #75
const stored75 = (int(copy75) & 1023) + 1 // #75
fn value_75() int { return (int(-(u16_a + u8_b)) & 1023) + 1 } // #75
fn from_copy_75() int { return (int(copy75) & 1023) + 1 } // #75
const copy76 = -(u16_a + i16_b) // #76
const size76 = (int(-(u16_a + i16_b)) & 1023) + 1 // #76
const stored76 = (int(copy76) & 1023) + 1 // #76
fn value_76() int { return (int(-(u16_a + i16_b)) & 1023) + 1 } // #76
fn from_copy_76() int { return (int(copy76) & 1023) + 1 } // #76
const copy77 = -(u16_a + u32_b) // #77
const size77 = (int(-(u16_a + u32_b)) & 1023) + 1 // #77
const stored77 = (int(copy77) & 1023) + 1 // #77
fn value_77() int { return (int(-(u16_a + u32_b)) & 1023) + 1 } // #77
fn from_copy_77() int { return (int(copy77) & 1023) + 1 } // #77
const copy78 = -(u16_a + lit_b) // #78
const size78 = (int(-(u16_a + lit_b)) & 1023) + 1 // #78
const stored78 = (int(copy78) & 1023) + 1 // #78
fn value_78() int { return (int(-(u16_a + lit_b)) & 1023) + 1 } // #78
fn from_copy_78() int { return (int(copy78) & 1023) + 1 } // #78
const copy79 = -(u32_a + i8_b) // #79
const size79 = (int(-(u32_a + i8_b)) & 1023) + 1 // #79
const stored79 = (int(copy79) & 1023) + 1 // #79
fn value_79() int { return (int(-(u32_a + i8_b)) & 1023) + 1 } // #79
fn from_copy_79() int { return (int(copy79) & 1023) + 1 } // #79
const copy80 = -(u32_a + u8_b) // #80
const size80 = (int(-(u32_a + u8_b)) & 1023) + 1 // #80
const stored80 = (int(copy80) & 1023) + 1 // #80
fn value_80() int { return (int(-(u32_a + u8_b)) & 1023) + 1 } // #80
fn from_copy_80() int { return (int(copy80) & 1023) + 1 } // #80
const copy81 = -(u32_a + i16_b) // #81
const size81 = (int(-(u32_a + i16_b)) & 1023) + 1 // #81
const stored81 = (int(copy81) & 1023) + 1 // #81
fn value_81() int { return (int(-(u32_a + i16_b)) & 1023) + 1 } // #81
fn from_copy_81() int { return (int(copy81) & 1023) + 1 } // #81
const copy82 = -(u32_a + u32_b) // #82
const size82 = (int(-(u32_a + u32_b)) & 1023) + 1 // #82
const stored82 = (int(copy82) & 1023) + 1 // #82
fn value_82() int { return (int(-(u32_a + u32_b)) & 1023) + 1 } // #82
fn from_copy_82() int { return (int(copy82) & 1023) + 1 } // #82
const copy83 = -(u32_a + lit_b) // #83
const size83 = (int(-(u32_a + lit_b)) & 1023) + 1 // #83
const stored83 = (int(copy83) & 1023) + 1 // #83
fn value_83() int { return (int(-(u32_a + lit_b)) & 1023) + 1 } // #83
fn from_copy_83() int { return (int(copy83) & 1023) + 1 } // #83
const copy84 = -(lit_a + i8_b) // #84
const size84 = (int(-(lit_a + i8_b)) & 1023) + 1 // #84
const stored84 = (int(copy84) & 1023) + 1 // #84
fn value_84() int { return (int(-(lit_a + i8_b)) & 1023) + 1 } // #84
fn from_copy_84() int { return (int(copy84) & 1023) + 1 } // #84
const copy85 = -(lit_a + u8_b) // #85
const size85 = (int(-(lit_a + u8_b)) & 1023) + 1 // #85
const stored85 = (int(copy85) & 1023) + 1 // #85
fn value_85() int { return (int(-(lit_a + u8_b)) & 1023) + 1 } // #85
fn from_copy_85() int { return (int(copy85) & 1023) + 1 } // #85
const copy86 = -(lit_a + i16_b) // #86
const size86 = (int(-(lit_a + i16_b)) & 1023) + 1 // #86
const stored86 = (int(copy86) & 1023) + 1 // #86
fn value_86() int { return (int(-(lit_a + i16_b)) & 1023) + 1 } // #86
fn from_copy_86() int { return (int(copy86) & 1023) + 1 } // #86
const copy87 = -(lit_a + u32_b) // #87
const size87 = (int(-(lit_a + u32_b)) & 1023) + 1 // #87
const stored87 = (int(copy87) & 1023) + 1 // #87
fn value_87() int { return (int(-(lit_a + u32_b)) & 1023) + 1 } // #87
fn from_copy_87() int { return (int(copy87) & 1023) + 1 } // #87
const copy88 = -(lit_a + lit_b) // #88
const size88 = (int(-(lit_a + lit_b)) & 1023) + 1 // #88
const stored88 = (int(copy88) & 1023) + 1 // #88
fn value_88() int { return (int(-(lit_a + lit_b)) & 1023) + 1 } // #88
fn from_copy_88() int { return (int(copy88) & 1023) + 1 } // #88
const copy89 = -(sum_a + i8_b) // #89
const size89 = (int(-(sum_a + i8_b)) & 1023) + 1 // #89
const stored89 = (int(copy89) & 1023) + 1 // #89
fn value_89() int { return (int(-(sum_a + i8_b)) & 1023) + 1 } // #89
fn from_copy_89() int { return (int(copy89) & 1023) + 1 } // #89
const copy90 = -(sum_a + u8_b) // #90
const size90 = (int(-(sum_a + u8_b)) & 1023) + 1 // #90
const stored90 = (int(copy90) & 1023) + 1 // #90
fn value_90() int { return (int(-(sum_a + u8_b)) & 1023) + 1 } // #90
fn from_copy_90() int { return (int(copy90) & 1023) + 1 } // #90
const copy91 = -(sum_a + i16_b) // #91
const size91 = (int(-(sum_a + i16_b)) & 1023) + 1 // #91
const stored91 = (int(copy91) & 1023) + 1 // #91
fn value_91() int { return (int(-(sum_a + i16_b)) & 1023) + 1 } // #91
fn from_copy_91() int { return (int(copy91) & 1023) + 1 } // #91
const copy92 = -(sum_a + u32_b) // #92
const size92 = (int(-(sum_a + u32_b)) & 1023) + 1 // #92
const stored92 = (int(copy92) & 1023) + 1 // #92
fn value_92() int { return (int(-(sum_a + u32_b)) & 1023) + 1 } // #92
fn from_copy_92() int { return (int(copy92) & 1023) + 1 } // #92
const copy93 = -(sum_a + lit_b) // #93
const size93 = (int(-(sum_a + lit_b)) & 1023) + 1 // #93
const stored93 = (int(copy93) & 1023) + 1 // #93
fn value_93() int { return (int(-(sum_a + lit_b)) & 1023) + 1 } // #93
fn from_copy_93() int { return (int(copy93) & 1023) + 1 } // #93
const copy94 = ~(i8_a + i8_b) // #94
const size94 = (int(~(i8_a + i8_b)) & 1023) + 1 // #94
const stored94 = (int(copy94) & 1023) + 1 // #94
fn value_94() int { return (int(~(i8_a + i8_b)) & 1023) + 1 } // #94
fn from_copy_94() int { return (int(copy94) & 1023) + 1 } // #94
const copy95 = ~(i8_a + u8_b) // #95
const size95 = (int(~(i8_a + u8_b)) & 1023) + 1 // #95
const stored95 = (int(copy95) & 1023) + 1 // #95
fn value_95() int { return (int(~(i8_a + u8_b)) & 1023) + 1 } // #95
fn from_copy_95() int { return (int(copy95) & 1023) + 1 } // #95
const copy96 = ~(i8_a + i16_b) // #96
const size96 = (int(~(i8_a + i16_b)) & 1023) + 1 // #96
const stored96 = (int(copy96) & 1023) + 1 // #96
fn value_96() int { return (int(~(i8_a + i16_b)) & 1023) + 1 } // #96
fn from_copy_96() int { return (int(copy96) & 1023) + 1 } // #96
const copy97 = ~(i8_a + u32_b) // #97
const size97 = (int(~(i8_a + u32_b)) & 1023) + 1 // #97
const stored97 = (int(copy97) & 1023) + 1 // #97
fn value_97() int { return (int(~(i8_a + u32_b)) & 1023) + 1 } // #97
fn from_copy_97() int { return (int(copy97) & 1023) + 1 } // #97
const copy98 = ~(i8_a + lit_b) // #98
const size98 = (int(~(i8_a + lit_b)) & 1023) + 1 // #98
const stored98 = (int(copy98) & 1023) + 1 // #98
fn value_98() int { return (int(~(i8_a + lit_b)) & 1023) + 1 } // #98
fn from_copy_98() int { return (int(copy98) & 1023) + 1 } // #98
const copy99 = ~(u8_a + i8_b) // #99
const size99 = (int(~(u8_a + i8_b)) & 1023) + 1 // #99
const stored99 = (int(copy99) & 1023) + 1 // #99
fn value_99() int { return (int(~(u8_a + i8_b)) & 1023) + 1 } // #99
fn from_copy_99() int { return (int(copy99) & 1023) + 1 } // #99
const copy100 = ~(u8_a + u8_b) // #100
const size100 = (int(~(u8_a + u8_b)) & 1023) + 1 // #100
const stored100 = (int(copy100) & 1023) + 1 // #100
fn value_100() int { return (int(~(u8_a + u8_b)) & 1023) + 1 } // #100
fn from_copy_100() int { return (int(copy100) & 1023) + 1 } // #100
const copy101 = ~(u8_a + i16_b) // #101
const size101 = (int(~(u8_a + i16_b)) & 1023) + 1 // #101
const stored101 = (int(copy101) & 1023) + 1 // #101
fn value_101() int { return (int(~(u8_a + i16_b)) & 1023) + 1 } // #101
fn from_copy_101() int { return (int(copy101) & 1023) + 1 } // #101
const copy102 = ~(u8_a + u32_b) // #102
const size102 = (int(~(u8_a + u32_b)) & 1023) + 1 // #102
const stored102 = (int(copy102) & 1023) + 1 // #102
fn value_102() int { return (int(~(u8_a + u32_b)) & 1023) + 1 } // #102
fn from_copy_102() int { return (int(copy102) & 1023) + 1 } // #102
const copy103 = ~(u8_a + lit_b) // #103
const size103 = (int(~(u8_a + lit_b)) & 1023) + 1 // #103
const stored103 = (int(copy103) & 1023) + 1 // #103
fn value_103() int { return (int(~(u8_a + lit_b)) & 1023) + 1 } // #103
fn from_copy_103() int { return (int(copy103) & 1023) + 1 } // #103
const copy104 = ~(u16_a + i8_b) // #104
const size104 = (int(~(u16_a + i8_b)) & 1023) + 1 // #104
const stored104 = (int(copy104) & 1023) + 1 // #104
fn value_104() int { return (int(~(u16_a + i8_b)) & 1023) + 1 } // #104
fn from_copy_104() int { return (int(copy104) & 1023) + 1 } // #104
const copy105 = ~(u16_a + u8_b) // #105
const size105 = (int(~(u16_a + u8_b)) & 1023) + 1 // #105
const stored105 = (int(copy105) & 1023) + 1 // #105
fn value_105() int { return (int(~(u16_a + u8_b)) & 1023) + 1 } // #105
fn from_copy_105() int { return (int(copy105) & 1023) + 1 } // #105
const copy106 = ~(u16_a + i16_b) // #106
const size106 = (int(~(u16_a + i16_b)) & 1023) + 1 // #106
const stored106 = (int(copy106) & 1023) + 1 // #106
fn value_106() int { return (int(~(u16_a + i16_b)) & 1023) + 1 } // #106
fn from_copy_106() int { return (int(copy106) & 1023) + 1 } // #106
const copy107 = ~(u16_a + u32_b) // #107
const size107 = (int(~(u16_a + u32_b)) & 1023) + 1 // #107
const stored107 = (int(copy107) & 1023) + 1 // #107
fn value_107() int { return (int(~(u16_a + u32_b)) & 1023) + 1 } // #107
fn from_copy_107() int { return (int(copy107) & 1023) + 1 } // #107
const copy108 = ~(u16_a + lit_b) // #108
const size108 = (int(~(u16_a + lit_b)) & 1023) + 1 // #108
const stored108 = (int(copy108) & 1023) + 1 // #108
fn value_108() int { return (int(~(u16_a + lit_b)) & 1023) + 1 } // #108
fn from_copy_108() int { return (int(copy108) & 1023) + 1 } // #108
const copy109 = ~(u32_a + i8_b) // #109
const size109 = (int(~(u32_a + i8_b)) & 1023) + 1 // #109
const stored109 = (int(copy109) & 1023) + 1 // #109
fn value_109() int { return (int(~(u32_a + i8_b)) & 1023) + 1 } // #109
fn from_copy_109() int { return (int(copy109) & 1023) + 1 } // #109
const copy110 = ~(u32_a + u8_b) // #110
const size110 = (int(~(u32_a + u8_b)) & 1023) + 1 // #110
const stored110 = (int(copy110) & 1023) + 1 // #110
fn value_110() int { return (int(~(u32_a + u8_b)) & 1023) + 1 } // #110
fn from_copy_110() int { return (int(copy110) & 1023) + 1 } // #110
const copy111 = ~(u32_a + i16_b) // #111
const size111 = (int(~(u32_a + i16_b)) & 1023) + 1 // #111
const stored111 = (int(copy111) & 1023) + 1 // #111
fn value_111() int { return (int(~(u32_a + i16_b)) & 1023) + 1 } // #111
fn from_copy_111() int { return (int(copy111) & 1023) + 1 } // #111
const copy112 = ~(u32_a + u32_b) // #112
const size112 = (int(~(u32_a + u32_b)) & 1023) + 1 // #112
const stored112 = (int(copy112) & 1023) + 1 // #112
fn value_112() int { return (int(~(u32_a + u32_b)) & 1023) + 1 } // #112
fn from_copy_112() int { return (int(copy112) & 1023) + 1 } // #112
const copy113 = ~(u32_a + lit_b) // #113
const size113 = (int(~(u32_a + lit_b)) & 1023) + 1 // #113
const stored113 = (int(copy113) & 1023) + 1 // #113
fn value_113() int { return (int(~(u32_a + lit_b)) & 1023) + 1 } // #113
fn from_copy_113() int { return (int(copy113) & 1023) + 1 } // #113
const copy114 = ~(lit_a + i8_b) // #114
const size114 = (int(~(lit_a + i8_b)) & 1023) + 1 // #114
const stored114 = (int(copy114) & 1023) + 1 // #114
fn value_114() int { return (int(~(lit_a + i8_b)) & 1023) + 1 } // #114
fn from_copy_114() int { return (int(copy114) & 1023) + 1 } // #114
const copy115 = ~(lit_a + u8_b) // #115
const size115 = (int(~(lit_a + u8_b)) & 1023) + 1 // #115
const stored115 = (int(copy115) & 1023) + 1 // #115
fn value_115() int { return (int(~(lit_a + u8_b)) & 1023) + 1 } // #115
fn from_copy_115() int { return (int(copy115) & 1023) + 1 } // #115
const copy116 = ~(lit_a + i16_b) // #116
const size116 = (int(~(lit_a + i16_b)) & 1023) + 1 // #116
const stored116 = (int(copy116) & 1023) + 1 // #116
fn value_116() int { return (int(~(lit_a + i16_b)) & 1023) + 1 } // #116
fn from_copy_116() int { return (int(copy116) & 1023) + 1 } // #116
const copy117 = ~(lit_a + u32_b) // #117
const size117 = (int(~(lit_a + u32_b)) & 1023) + 1 // #117
const stored117 = (int(copy117) & 1023) + 1 // #117
fn value_117() int { return (int(~(lit_a + u32_b)) & 1023) + 1 } // #117
fn from_copy_117() int { return (int(copy117) & 1023) + 1 } // #117
const copy118 = ~(lit_a + lit_b) // #118
const size118 = (int(~(lit_a + lit_b)) & 1023) + 1 // #118
const stored118 = (int(copy118) & 1023) + 1 // #118
fn value_118() int { return (int(~(lit_a + lit_b)) & 1023) + 1 } // #118
fn from_copy_118() int { return (int(copy118) & 1023) + 1 } // #118
const copy119 = ~(sum_a + i8_b) // #119
const size119 = (int(~(sum_a + i8_b)) & 1023) + 1 // #119
const stored119 = (int(copy119) & 1023) + 1 // #119
fn value_119() int { return (int(~(sum_a + i8_b)) & 1023) + 1 } // #119
fn from_copy_119() int { return (int(copy119) & 1023) + 1 } // #119
const copy120 = ~(sum_a + u8_b) // #120
const size120 = (int(~(sum_a + u8_b)) & 1023) + 1 // #120
const stored120 = (int(copy120) & 1023) + 1 // #120
fn value_120() int { return (int(~(sum_a + u8_b)) & 1023) + 1 } // #120
fn from_copy_120() int { return (int(copy120) & 1023) + 1 } // #120
const copy121 = ~(sum_a + i16_b) // #121
const size121 = (int(~(sum_a + i16_b)) & 1023) + 1 // #121
const stored121 = (int(copy121) & 1023) + 1 // #121
fn value_121() int { return (int(~(sum_a + i16_b)) & 1023) + 1 } // #121
fn from_copy_121() int { return (int(copy121) & 1023) + 1 } // #121
const copy122 = ~(sum_a + u32_b) // #122
const size122 = (int(~(sum_a + u32_b)) & 1023) + 1 // #122
const stored122 = (int(copy122) & 1023) + 1 // #122
fn value_122() int { return (int(~(sum_a + u32_b)) & 1023) + 1 } // #122
fn from_copy_122() int { return (int(copy122) & 1023) + 1 } // #122
const copy123 = ~(sum_a + lit_b) // #123
const size123 = (int(~(sum_a + lit_b)) & 1023) + 1 // #123
const stored123 = (int(copy123) & 1023) + 1 // #123
fn value_123() int { return (int(~(sum_a + lit_b)) & 1023) + 1 } // #123
fn from_copy_123() int { return (int(copy123) & 1023) + 1 } // #123

fn part0(mut c Counter) {
	c.check('-i8_a', size0, [size0]u8{}.len, [(int(-i8_a) & 1023) + 1]u8{}.len, stored0, [stored0]u8{}.len) // #0
	c.compare('-i8_a', size0, value_0()) // #0
	c.compare('stored -i8_a', stored0, from_copy_0()) // #0
	c.check('-i8_b', size1, [size1]u8{}.len, [(int(-i8_b) & 1023) + 1]u8{}.len, stored1, [stored1]u8{}.len) // #1
	c.compare('-i8_b', size1, value_1()) // #1
	c.compare('stored -i8_b', stored1, from_copy_1()) // #1
	c.check('-u8_a', size2, [size2]u8{}.len, [(int(-u8_a) & 1023) + 1]u8{}.len, stored2, [stored2]u8{}.len) // #2
	c.compare('-u8_a', size2, value_2()) // #2
	c.compare('stored -u8_a', stored2, from_copy_2()) // #2
	c.check('-u8_b', size3, [size3]u8{}.len, [(int(-u8_b) & 1023) + 1]u8{}.len, stored3, [stored3]u8{}.len) // #3
	c.compare('-u8_b', size3, value_3()) // #3
	c.compare('stored -u8_b', stored3, from_copy_3()) // #3
	c.check('-i16_a', size4, [size4]u8{}.len, [(int(-i16_a) & 1023) + 1]u8{}.len, stored4, [stored4]u8{}.len) // #4
	c.compare('-i16_a', size4, value_4()) // #4
	c.compare('stored -i16_a', stored4, from_copy_4()) // #4
	c.check('-i16_b', size5, [size5]u8{}.len, [(int(-i16_b) & 1023) + 1]u8{}.len, stored5, [stored5]u8{}.len) // #5
	c.compare('-i16_b', size5, value_5()) // #5
	c.compare('stored -i16_b', stored5, from_copy_5()) // #5
	c.check('-u16_a', size6, [size6]u8{}.len, [(int(-u16_a) & 1023) + 1]u8{}.len, stored6, [stored6]u8{}.len) // #6
	c.compare('-u16_a', size6, value_6()) // #6
	c.compare('stored -u16_a', stored6, from_copy_6()) // #6
	c.check('-u16_b', size7, [size7]u8{}.len, [(int(-u16_b) & 1023) + 1]u8{}.len, stored7, [stored7]u8{}.len) // #7
	c.compare('-u16_b', size7, value_7()) // #7
	c.compare('stored -u16_b', stored7, from_copy_7()) // #7
	c.check('-i32_a', size8, [size8]u8{}.len, [(int(-i32_a) & 1023) + 1]u8{}.len, stored8, [stored8]u8{}.len) // #8
	c.compare('-i32_a', size8, value_8()) // #8
	c.compare('stored -i32_a', stored8, from_copy_8()) // #8
	c.check('-i32_b', size9, [size9]u8{}.len, [(int(-i32_b) & 1023) + 1]u8{}.len, stored9, [stored9]u8{}.len) // #9
	c.compare('-i32_b', size9, value_9()) // #9
	c.compare('stored -i32_b', stored9, from_copy_9()) // #9
	c.check('-u32_a', size10, [size10]u8{}.len, [(int(-u32_a) & 1023) + 1]u8{}.len, stored10, [stored10]u8{}.len) // #10
	c.compare('-u32_a', size10, value_10()) // #10
	c.compare('stored -u32_a', stored10, from_copy_10()) // #10
	c.check('-u32_b', size11, [size11]u8{}.len, [(int(-u32_b) & 1023) + 1]u8{}.len, stored11, [stored11]u8{}.len) // #11
	c.compare('-u32_b', size11, value_11()) // #11
	c.compare('stored -u32_b', stored11, from_copy_11()) // #11
	c.check('-i64_a', size12, [size12]u8{}.len, [(int(-i64_a) & 1023) + 1]u8{}.len, stored12, [stored12]u8{}.len) // #12
	c.compare('-i64_a', size12, value_12()) // #12
	c.compare('stored -i64_a', stored12, from_copy_12()) // #12
	c.check('-i64_b', size13, [size13]u8{}.len, [(int(-i64_b) & 1023) + 1]u8{}.len, stored13, [stored13]u8{}.len) // #13
	c.compare('-i64_b', size13, value_13()) // #13
	c.compare('stored -i64_b', stored13, from_copy_13()) // #13
	c.check('-u64_a', size14, [size14]u8{}.len, [(int(-u64_a) & 1023) + 1]u8{}.len, stored14, [stored14]u8{}.len) // #14
	c.compare('-u64_a', size14, value_14()) // #14
	c.compare('stored -u64_a', stored14, from_copy_14()) // #14
	c.check('-u64_b', size15, [size15]u8{}.len, [(int(-u64_b) & 1023) + 1]u8{}.len, stored15, [stored15]u8{}.len) // #15
	c.compare('-u64_b', size15, value_15()) // #15
	c.compare('stored -u64_b', stored15, from_copy_15()) // #15
	c.check('-int_a', size16, [size16]u8{}.len, [(int(-int_a) & 1023) + 1]u8{}.len, stored16, [stored16]u8{}.len) // #16
	c.compare('-int_a', size16, value_16()) // #16
	c.compare('stored -int_a', stored16, from_copy_16()) // #16
	c.check('-int_b', size17, [size17]u8{}.len, [(int(-int_b) & 1023) + 1]u8{}.len, stored17, [stored17]u8{}.len) // #17
	c.compare('-int_b', size17, value_17()) // #17
	c.compare('stored -int_b', stored17, from_copy_17()) // #17
	c.check('-lit_a', size18, [size18]u8{}.len, [(int(-lit_a) & 1023) + 1]u8{}.len, stored18, [stored18]u8{}.len) // #18
	c.compare('-lit_a', size18, value_18()) // #18
	c.compare('stored -lit_a', stored18, from_copy_18()) // #18
	c.check('-lit_b', size19, [size19]u8{}.len, [(int(-lit_b) & 1023) + 1]u8{}.len, stored19, [stored19]u8{}.len) // #19
	c.compare('-lit_b', size19, value_19()) // #19
	c.compare('stored -lit_b', stored19, from_copy_19()) // #19
	c.check('-sum_a', size20, [size20]u8{}.len, [(int(-sum_a) & 1023) + 1]u8{}.len, stored20, [stored20]u8{}.len) // #20
	c.compare('-sum_a', size20, value_20()) // #20
	c.compare('stored -sum_a', stored20, from_copy_20()) // #20
	c.check('-sum_b', size21, [size21]u8{}.len, [(int(-sum_b) & 1023) + 1]u8{}.len, stored21, [stored21]u8{}.len) // #21
	c.compare('-sum_b', size21, value_21()) // #21
	c.compare('stored -sum_b', stored21, from_copy_21()) // #21
	c.check('-rune_a', size22, [size22]u8{}.len, [(int(-rune_a) & 1023) + 1]u8{}.len, stored22, [stored22]u8{}.len) // #22
	c.compare('-rune_a', size22, value_22()) // #22
	c.compare('stored -rune_a', stored22, from_copy_22()) // #22
	c.check('-rune_b', size23, [size23]u8{}.len, [(int(-rune_b) & 1023) + 1]u8{}.len, stored23, [stored23]u8{}.len) // #23
	c.compare('-rune_b', size23, value_23()) // #23
	c.compare('stored -rune_b', stored23, from_copy_23()) // #23
	c.check('-usize_a', size24, [size24]u8{}.len, [(int(-usize_a) & 1023) + 1]u8{}.len, stored24, [stored24]u8{}.len) // #24
	c.compare('-usize_a', size24, value_24()) // #24
	c.compare('stored -usize_a', stored24, from_copy_24()) // #24
	c.check('-usize_b', size25, [size25]u8{}.len, [(int(-usize_b) & 1023) + 1]u8{}.len, stored25, [stored25]u8{}.len) // #25
	c.compare('-usize_b', size25, value_25()) // #25
	c.compare('stored -usize_b', stored25, from_copy_25()) // #25
	c.check('-isize_a', size26, [size26]u8{}.len, [(int(-isize_a) & 1023) + 1]u8{}.len, stored26, [stored26]u8{}.len) // #26
	c.compare('-isize_a', size26, value_26()) // #26
	c.compare('stored -isize_a', stored26, from_copy_26()) // #26
	c.check('-isize_b', size27, [size27]u8{}.len, [(int(-isize_b) & 1023) + 1]u8{}.len, stored27, [stored27]u8{}.len) // #27
	c.compare('-isize_b', size27, value_27()) // #27
	c.compare('stored -isize_b', stored27, from_copy_27()) // #27
	c.check('-char_a', size28, [size28]u8{}.len, [(int(-char_a) & 1023) + 1]u8{}.len, stored28, [stored28]u8{}.len) // #28
	c.compare('-char_a', size28, value_28()) // #28
	c.compare('stored -char_a', stored28, from_copy_28()) // #28
	c.check('-char_b', size29, [size29]u8{}.len, [(int(-char_b) & 1023) + 1]u8{}.len, stored29, [stored29]u8{}.len) // #29
	c.compare('-char_b', size29, value_29()) // #29
	c.compare('stored -char_b', stored29, from_copy_29()) // #29
}

fn part1(mut c Counter) {
	c.check('-size_a', size30, [size30]u8{}.len, [(int(-size_a) & 1023) + 1]u8{}.len, stored30, [stored30]u8{}.len) // #30
	c.compare('-size_a', size30, value_30()) // #30
	c.compare('stored -size_a', stored30, from_copy_30()) // #30
	c.check('-size_b', size31, [size31]u8{}.len, [(int(-size_b) & 1023) + 1]u8{}.len, stored31, [stored31]u8{}.len) // #31
	c.compare('-size_b', size31, value_31()) // #31
	c.compare('stored -size_b', stored31, from_copy_31()) // #31
	c.check('~i8_a', size32, [size32]u8{}.len, [(int(~i8_a) & 1023) + 1]u8{}.len, stored32, [stored32]u8{}.len) // #32
	c.compare('~i8_a', size32, value_32()) // #32
	c.compare('stored ~i8_a', stored32, from_copy_32()) // #32
	c.check('~i8_b', size33, [size33]u8{}.len, [(int(~i8_b) & 1023) + 1]u8{}.len, stored33, [stored33]u8{}.len) // #33
	c.compare('~i8_b', size33, value_33()) // #33
	c.compare('stored ~i8_b', stored33, from_copy_33()) // #33
	c.check('~u8_a', size34, [size34]u8{}.len, [(int(~u8_a) & 1023) + 1]u8{}.len, stored34, [stored34]u8{}.len) // #34
	c.compare('~u8_a', size34, value_34()) // #34
	c.compare('stored ~u8_a', stored34, from_copy_34()) // #34
	c.check('~u8_b', size35, [size35]u8{}.len, [(int(~u8_b) & 1023) + 1]u8{}.len, stored35, [stored35]u8{}.len) // #35
	c.compare('~u8_b', size35, value_35()) // #35
	c.compare('stored ~u8_b', stored35, from_copy_35()) // #35
	c.check('~i16_a', size36, [size36]u8{}.len, [(int(~i16_a) & 1023) + 1]u8{}.len, stored36, [stored36]u8{}.len) // #36
	c.compare('~i16_a', size36, value_36()) // #36
	c.compare('stored ~i16_a', stored36, from_copy_36()) // #36
	c.check('~i16_b', size37, [size37]u8{}.len, [(int(~i16_b) & 1023) + 1]u8{}.len, stored37, [stored37]u8{}.len) // #37
	c.compare('~i16_b', size37, value_37()) // #37
	c.compare('stored ~i16_b', stored37, from_copy_37()) // #37
	c.check('~u16_a', size38, [size38]u8{}.len, [(int(~u16_a) & 1023) + 1]u8{}.len, stored38, [stored38]u8{}.len) // #38
	c.compare('~u16_a', size38, value_38()) // #38
	c.compare('stored ~u16_a', stored38, from_copy_38()) // #38
	c.check('~u16_b', size39, [size39]u8{}.len, [(int(~u16_b) & 1023) + 1]u8{}.len, stored39, [stored39]u8{}.len) // #39
	c.compare('~u16_b', size39, value_39()) // #39
	c.compare('stored ~u16_b', stored39, from_copy_39()) // #39
	c.check('~i32_a', size40, [size40]u8{}.len, [(int(~i32_a) & 1023) + 1]u8{}.len, stored40, [stored40]u8{}.len) // #40
	c.compare('~i32_a', size40, value_40()) // #40
	c.compare('stored ~i32_a', stored40, from_copy_40()) // #40
	c.check('~i32_b', size41, [size41]u8{}.len, [(int(~i32_b) & 1023) + 1]u8{}.len, stored41, [stored41]u8{}.len) // #41
	c.compare('~i32_b', size41, value_41()) // #41
	c.compare('stored ~i32_b', stored41, from_copy_41()) // #41
	c.check('~u32_a', size42, [size42]u8{}.len, [(int(~u32_a) & 1023) + 1]u8{}.len, stored42, [stored42]u8{}.len) // #42
	c.compare('~u32_a', size42, value_42()) // #42
	c.compare('stored ~u32_a', stored42, from_copy_42()) // #42
	c.check('~u32_b', size43, [size43]u8{}.len, [(int(~u32_b) & 1023) + 1]u8{}.len, stored43, [stored43]u8{}.len) // #43
	c.compare('~u32_b', size43, value_43()) // #43
	c.compare('stored ~u32_b', stored43, from_copy_43()) // #43
	c.check('~i64_a', size44, [size44]u8{}.len, [(int(~i64_a) & 1023) + 1]u8{}.len, stored44, [stored44]u8{}.len) // #44
	c.compare('~i64_a', size44, value_44()) // #44
	c.compare('stored ~i64_a', stored44, from_copy_44()) // #44
	c.check('~i64_b', size45, [size45]u8{}.len, [(int(~i64_b) & 1023) + 1]u8{}.len, stored45, [stored45]u8{}.len) // #45
	c.compare('~i64_b', size45, value_45()) // #45
	c.compare('stored ~i64_b', stored45, from_copy_45()) // #45
	c.check('~u64_a', size46, [size46]u8{}.len, [(int(~u64_a) & 1023) + 1]u8{}.len, stored46, [stored46]u8{}.len) // #46
	c.compare('~u64_a', size46, value_46()) // #46
	c.compare('stored ~u64_a', stored46, from_copy_46()) // #46
	c.check('~u64_b', size47, [size47]u8{}.len, [(int(~u64_b) & 1023) + 1]u8{}.len, stored47, [stored47]u8{}.len) // #47
	c.compare('~u64_b', size47, value_47()) // #47
	c.compare('stored ~u64_b', stored47, from_copy_47()) // #47
	c.check('~int_a', size48, [size48]u8{}.len, [(int(~int_a) & 1023) + 1]u8{}.len, stored48, [stored48]u8{}.len) // #48
	c.compare('~int_a', size48, value_48()) // #48
	c.compare('stored ~int_a', stored48, from_copy_48()) // #48
	c.check('~int_b', size49, [size49]u8{}.len, [(int(~int_b) & 1023) + 1]u8{}.len, stored49, [stored49]u8{}.len) // #49
	c.compare('~int_b', size49, value_49()) // #49
	c.compare('stored ~int_b', stored49, from_copy_49()) // #49
	c.check('~lit_a', size50, [size50]u8{}.len, [(int(~lit_a) & 1023) + 1]u8{}.len, stored50, [stored50]u8{}.len) // #50
	c.compare('~lit_a', size50, value_50()) // #50
	c.compare('stored ~lit_a', stored50, from_copy_50()) // #50
	c.check('~lit_b', size51, [size51]u8{}.len, [(int(~lit_b) & 1023) + 1]u8{}.len, stored51, [stored51]u8{}.len) // #51
	c.compare('~lit_b', size51, value_51()) // #51
	c.compare('stored ~lit_b', stored51, from_copy_51()) // #51
	c.check('~sum_a', size52, [size52]u8{}.len, [(int(~sum_a) & 1023) + 1]u8{}.len, stored52, [stored52]u8{}.len) // #52
	c.compare('~sum_a', size52, value_52()) // #52
	c.compare('stored ~sum_a', stored52, from_copy_52()) // #52
	c.check('~sum_b', size53, [size53]u8{}.len, [(int(~sum_b) & 1023) + 1]u8{}.len, stored53, [stored53]u8{}.len) // #53
	c.compare('~sum_b', size53, value_53()) // #53
	c.compare('stored ~sum_b', stored53, from_copy_53()) // #53
	c.check('~rune_a', size54, [size54]u8{}.len, [(int(~rune_a) & 1023) + 1]u8{}.len, stored54, [stored54]u8{}.len) // #54
	c.compare('~rune_a', size54, value_54()) // #54
	c.compare('stored ~rune_a', stored54, from_copy_54()) // #54
	c.check('~rune_b', size55, [size55]u8{}.len, [(int(~rune_b) & 1023) + 1]u8{}.len, stored55, [stored55]u8{}.len) // #55
	c.compare('~rune_b', size55, value_55()) // #55
	c.compare('stored ~rune_b', stored55, from_copy_55()) // #55
	c.check('~usize_a', size56, [size56]u8{}.len, [(int(~usize_a) & 1023) + 1]u8{}.len, stored56, [stored56]u8{}.len) // #56
	c.compare('~usize_a', size56, value_56()) // #56
	c.compare('stored ~usize_a', stored56, from_copy_56()) // #56
	c.check('~usize_b', size57, [size57]u8{}.len, [(int(~usize_b) & 1023) + 1]u8{}.len, stored57, [stored57]u8{}.len) // #57
	c.compare('~usize_b', size57, value_57()) // #57
	c.compare('stored ~usize_b', stored57, from_copy_57()) // #57
	c.check('~isize_a', size58, [size58]u8{}.len, [(int(~isize_a) & 1023) + 1]u8{}.len, stored58, [stored58]u8{}.len) // #58
	c.compare('~isize_a', size58, value_58()) // #58
	c.compare('stored ~isize_a', stored58, from_copy_58()) // #58
	c.check('~isize_b', size59, [size59]u8{}.len, [(int(~isize_b) & 1023) + 1]u8{}.len, stored59, [stored59]u8{}.len) // #59
	c.compare('~isize_b', size59, value_59()) // #59
	c.compare('stored ~isize_b', stored59, from_copy_59()) // #59
}

fn part2(mut c Counter) {
	c.check('~char_a', size60, [size60]u8{}.len, [(int(~char_a) & 1023) + 1]u8{}.len, stored60, [stored60]u8{}.len) // #60
	c.compare('~char_a', size60, value_60()) // #60
	c.compare('stored ~char_a', stored60, from_copy_60()) // #60
	c.check('~char_b', size61, [size61]u8{}.len, [(int(~char_b) & 1023) + 1]u8{}.len, stored61, [stored61]u8{}.len) // #61
	c.compare('~char_b', size61, value_61()) // #61
	c.compare('stored ~char_b', stored61, from_copy_61()) // #61
	c.check('~size_a', size62, [size62]u8{}.len, [(int(~size_a) & 1023) + 1]u8{}.len, stored62, [stored62]u8{}.len) // #62
	c.compare('~size_a', size62, value_62()) // #62
	c.compare('stored ~size_a', stored62, from_copy_62()) // #62
	c.check('~size_b', size63, [size63]u8{}.len, [(int(~size_b) & 1023) + 1]u8{}.len, stored63, [stored63]u8{}.len) // #63
	c.compare('~size_b', size63, value_63()) // #63
	c.compare('stored ~size_b', stored63, from_copy_63()) // #63
	c.check('-(i8_a + i8_b)', size64, [size64]u8{}.len, [(int(-(i8_a + i8_b)) & 1023) + 1]u8{}.len, stored64, [stored64]u8{}.len) // #64
	c.compare('-(i8_a + i8_b)', size64, value_64()) // #64
	c.compare('stored -(i8_a + i8_b)', stored64, from_copy_64()) // #64
	c.check('-(i8_a + u8_b)', size65, [size65]u8{}.len, [(int(-(i8_a + u8_b)) & 1023) + 1]u8{}.len, stored65, [stored65]u8{}.len) // #65
	c.compare('-(i8_a + u8_b)', size65, value_65()) // #65
	c.compare('stored -(i8_a + u8_b)', stored65, from_copy_65()) // #65
	c.check('-(i8_a + i16_b)', size66, [size66]u8{}.len, [(int(-(i8_a + i16_b)) & 1023) + 1]u8{}.len, stored66, [stored66]u8{}.len) // #66
	c.compare('-(i8_a + i16_b)', size66, value_66()) // #66
	c.compare('stored -(i8_a + i16_b)', stored66, from_copy_66()) // #66
	c.check('-(i8_a + u32_b)', size67, [size67]u8{}.len, [(int(-(i8_a + u32_b)) & 1023) + 1]u8{}.len, stored67, [stored67]u8{}.len) // #67
	c.compare('-(i8_a + u32_b)', size67, value_67()) // #67
	c.compare('stored -(i8_a + u32_b)', stored67, from_copy_67()) // #67
	c.check('-(i8_a + lit_b)', size68, [size68]u8{}.len, [(int(-(i8_a + lit_b)) & 1023) + 1]u8{}.len, stored68, [stored68]u8{}.len) // #68
	c.compare('-(i8_a + lit_b)', size68, value_68()) // #68
	c.compare('stored -(i8_a + lit_b)', stored68, from_copy_68()) // #68
	c.check('-(u8_a + i8_b)', size69, [size69]u8{}.len, [(int(-(u8_a + i8_b)) & 1023) + 1]u8{}.len, stored69, [stored69]u8{}.len) // #69
	c.compare('-(u8_a + i8_b)', size69, value_69()) // #69
	c.compare('stored -(u8_a + i8_b)', stored69, from_copy_69()) // #69
	c.check('-(u8_a + u8_b)', size70, [size70]u8{}.len, [(int(-(u8_a + u8_b)) & 1023) + 1]u8{}.len, stored70, [stored70]u8{}.len) // #70
	c.compare('-(u8_a + u8_b)', size70, value_70()) // #70
	c.compare('stored -(u8_a + u8_b)', stored70, from_copy_70()) // #70
	c.check('-(u8_a + i16_b)', size71, [size71]u8{}.len, [(int(-(u8_a + i16_b)) & 1023) + 1]u8{}.len, stored71, [stored71]u8{}.len) // #71
	c.compare('-(u8_a + i16_b)', size71, value_71()) // #71
	c.compare('stored -(u8_a + i16_b)', stored71, from_copy_71()) // #71
	c.check('-(u8_a + u32_b)', size72, [size72]u8{}.len, [(int(-(u8_a + u32_b)) & 1023) + 1]u8{}.len, stored72, [stored72]u8{}.len) // #72
	c.compare('-(u8_a + u32_b)', size72, value_72()) // #72
	c.compare('stored -(u8_a + u32_b)', stored72, from_copy_72()) // #72
	c.check('-(u8_a + lit_b)', size73, [size73]u8{}.len, [(int(-(u8_a + lit_b)) & 1023) + 1]u8{}.len, stored73, [stored73]u8{}.len) // #73
	c.compare('-(u8_a + lit_b)', size73, value_73()) // #73
	c.compare('stored -(u8_a + lit_b)', stored73, from_copy_73()) // #73
	c.check('-(u16_a + i8_b)', size74, [size74]u8{}.len, [(int(-(u16_a + i8_b)) & 1023) + 1]u8{}.len, stored74, [stored74]u8{}.len) // #74
	c.compare('-(u16_a + i8_b)', size74, value_74()) // #74
	c.compare('stored -(u16_a + i8_b)', stored74, from_copy_74()) // #74
	c.check('-(u16_a + u8_b)', size75, [size75]u8{}.len, [(int(-(u16_a + u8_b)) & 1023) + 1]u8{}.len, stored75, [stored75]u8{}.len) // #75
	c.compare('-(u16_a + u8_b)', size75, value_75()) // #75
	c.compare('stored -(u16_a + u8_b)', stored75, from_copy_75()) // #75
	c.check('-(u16_a + i16_b)', size76, [size76]u8{}.len, [(int(-(u16_a + i16_b)) & 1023) + 1]u8{}.len, stored76, [stored76]u8{}.len) // #76
	c.compare('-(u16_a + i16_b)', size76, value_76()) // #76
	c.compare('stored -(u16_a + i16_b)', stored76, from_copy_76()) // #76
	c.check('-(u16_a + u32_b)', size77, [size77]u8{}.len, [(int(-(u16_a + u32_b)) & 1023) + 1]u8{}.len, stored77, [stored77]u8{}.len) // #77
	c.compare('-(u16_a + u32_b)', size77, value_77()) // #77
	c.compare('stored -(u16_a + u32_b)', stored77, from_copy_77()) // #77
	c.check('-(u16_a + lit_b)', size78, [size78]u8{}.len, [(int(-(u16_a + lit_b)) & 1023) + 1]u8{}.len, stored78, [stored78]u8{}.len) // #78
	c.compare('-(u16_a + lit_b)', size78, value_78()) // #78
	c.compare('stored -(u16_a + lit_b)', stored78, from_copy_78()) // #78
	c.check('-(u32_a + i8_b)', size79, [size79]u8{}.len, [(int(-(u32_a + i8_b)) & 1023) + 1]u8{}.len, stored79, [stored79]u8{}.len) // #79
	c.compare('-(u32_a + i8_b)', size79, value_79()) // #79
	c.compare('stored -(u32_a + i8_b)', stored79, from_copy_79()) // #79
	c.check('-(u32_a + u8_b)', size80, [size80]u8{}.len, [(int(-(u32_a + u8_b)) & 1023) + 1]u8{}.len, stored80, [stored80]u8{}.len) // #80
	c.compare('-(u32_a + u8_b)', size80, value_80()) // #80
	c.compare('stored -(u32_a + u8_b)', stored80, from_copy_80()) // #80
	c.check('-(u32_a + i16_b)', size81, [size81]u8{}.len, [(int(-(u32_a + i16_b)) & 1023) + 1]u8{}.len, stored81, [stored81]u8{}.len) // #81
	c.compare('-(u32_a + i16_b)', size81, value_81()) // #81
	c.compare('stored -(u32_a + i16_b)', stored81, from_copy_81()) // #81
	c.check('-(u32_a + u32_b)', size82, [size82]u8{}.len, [(int(-(u32_a + u32_b)) & 1023) + 1]u8{}.len, stored82, [stored82]u8{}.len) // #82
	c.compare('-(u32_a + u32_b)', size82, value_82()) // #82
	c.compare('stored -(u32_a + u32_b)', stored82, from_copy_82()) // #82
	c.check('-(u32_a + lit_b)', size83, [size83]u8{}.len, [(int(-(u32_a + lit_b)) & 1023) + 1]u8{}.len, stored83, [stored83]u8{}.len) // #83
	c.compare('-(u32_a + lit_b)', size83, value_83()) // #83
	c.compare('stored -(u32_a + lit_b)', stored83, from_copy_83()) // #83
	c.check('-(lit_a + i8_b)', size84, [size84]u8{}.len, [(int(-(lit_a + i8_b)) & 1023) + 1]u8{}.len, stored84, [stored84]u8{}.len) // #84
	c.compare('-(lit_a + i8_b)', size84, value_84()) // #84
	c.compare('stored -(lit_a + i8_b)', stored84, from_copy_84()) // #84
	c.check('-(lit_a + u8_b)', size85, [size85]u8{}.len, [(int(-(lit_a + u8_b)) & 1023) + 1]u8{}.len, stored85, [stored85]u8{}.len) // #85
	c.compare('-(lit_a + u8_b)', size85, value_85()) // #85
	c.compare('stored -(lit_a + u8_b)', stored85, from_copy_85()) // #85
	c.check('-(lit_a + i16_b)', size86, [size86]u8{}.len, [(int(-(lit_a + i16_b)) & 1023) + 1]u8{}.len, stored86, [stored86]u8{}.len) // #86
	c.compare('-(lit_a + i16_b)', size86, value_86()) // #86
	c.compare('stored -(lit_a + i16_b)', stored86, from_copy_86()) // #86
	c.check('-(lit_a + u32_b)', size87, [size87]u8{}.len, [(int(-(lit_a + u32_b)) & 1023) + 1]u8{}.len, stored87, [stored87]u8{}.len) // #87
	c.compare('-(lit_a + u32_b)', size87, value_87()) // #87
	c.compare('stored -(lit_a + u32_b)', stored87, from_copy_87()) // #87
	c.check('-(lit_a + lit_b)', size88, [size88]u8{}.len, [(int(-(lit_a + lit_b)) & 1023) + 1]u8{}.len, stored88, [stored88]u8{}.len) // #88
	c.compare('-(lit_a + lit_b)', size88, value_88()) // #88
	c.compare('stored -(lit_a + lit_b)', stored88, from_copy_88()) // #88
	c.check('-(sum_a + i8_b)', size89, [size89]u8{}.len, [(int(-(sum_a + i8_b)) & 1023) + 1]u8{}.len, stored89, [stored89]u8{}.len) // #89
	c.compare('-(sum_a + i8_b)', size89, value_89()) // #89
	c.compare('stored -(sum_a + i8_b)', stored89, from_copy_89()) // #89
}

fn part3(mut c Counter) {
	c.check('-(sum_a + u8_b)', size90, [size90]u8{}.len, [(int(-(sum_a + u8_b)) & 1023) + 1]u8{}.len, stored90, [stored90]u8{}.len) // #90
	c.compare('-(sum_a + u8_b)', size90, value_90()) // #90
	c.compare('stored -(sum_a + u8_b)', stored90, from_copy_90()) // #90
	c.check('-(sum_a + i16_b)', size91, [size91]u8{}.len, [(int(-(sum_a + i16_b)) & 1023) + 1]u8{}.len, stored91, [stored91]u8{}.len) // #91
	c.compare('-(sum_a + i16_b)', size91, value_91()) // #91
	c.compare('stored -(sum_a + i16_b)', stored91, from_copy_91()) // #91
	c.check('-(sum_a + u32_b)', size92, [size92]u8{}.len, [(int(-(sum_a + u32_b)) & 1023) + 1]u8{}.len, stored92, [stored92]u8{}.len) // #92
	c.compare('-(sum_a + u32_b)', size92, value_92()) // #92
	c.compare('stored -(sum_a + u32_b)', stored92, from_copy_92()) // #92
	c.check('-(sum_a + lit_b)', size93, [size93]u8{}.len, [(int(-(sum_a + lit_b)) & 1023) + 1]u8{}.len, stored93, [stored93]u8{}.len) // #93
	c.compare('-(sum_a + lit_b)', size93, value_93()) // #93
	c.compare('stored -(sum_a + lit_b)', stored93, from_copy_93()) // #93
	c.check('~(i8_a + i8_b)', size94, [size94]u8{}.len, [(int(~(i8_a + i8_b)) & 1023) + 1]u8{}.len, stored94, [stored94]u8{}.len) // #94
	c.compare('~(i8_a + i8_b)', size94, value_94()) // #94
	c.compare('stored ~(i8_a + i8_b)', stored94, from_copy_94()) // #94
	c.check('~(i8_a + u8_b)', size95, [size95]u8{}.len, [(int(~(i8_a + u8_b)) & 1023) + 1]u8{}.len, stored95, [stored95]u8{}.len) // #95
	c.compare('~(i8_a + u8_b)', size95, value_95()) // #95
	c.compare('stored ~(i8_a + u8_b)', stored95, from_copy_95()) // #95
	c.check('~(i8_a + i16_b)', size96, [size96]u8{}.len, [(int(~(i8_a + i16_b)) & 1023) + 1]u8{}.len, stored96, [stored96]u8{}.len) // #96
	c.compare('~(i8_a + i16_b)', size96, value_96()) // #96
	c.compare('stored ~(i8_a + i16_b)', stored96, from_copy_96()) // #96
	c.check('~(i8_a + u32_b)', size97, [size97]u8{}.len, [(int(~(i8_a + u32_b)) & 1023) + 1]u8{}.len, stored97, [stored97]u8{}.len) // #97
	c.compare('~(i8_a + u32_b)', size97, value_97()) // #97
	c.compare('stored ~(i8_a + u32_b)', stored97, from_copy_97()) // #97
	c.check('~(i8_a + lit_b)', size98, [size98]u8{}.len, [(int(~(i8_a + lit_b)) & 1023) + 1]u8{}.len, stored98, [stored98]u8{}.len) // #98
	c.compare('~(i8_a + lit_b)', size98, value_98()) // #98
	c.compare('stored ~(i8_a + lit_b)', stored98, from_copy_98()) // #98
	c.check('~(u8_a + i8_b)', size99, [size99]u8{}.len, [(int(~(u8_a + i8_b)) & 1023) + 1]u8{}.len, stored99, [stored99]u8{}.len) // #99
	c.compare('~(u8_a + i8_b)', size99, value_99()) // #99
	c.compare('stored ~(u8_a + i8_b)', stored99, from_copy_99()) // #99
	c.check('~(u8_a + u8_b)', size100, [size100]u8{}.len, [(int(~(u8_a + u8_b)) & 1023) + 1]u8{}.len, stored100, [stored100]u8{}.len) // #100
	c.compare('~(u8_a + u8_b)', size100, value_100()) // #100
	c.compare('stored ~(u8_a + u8_b)', stored100, from_copy_100()) // #100
	c.check('~(u8_a + i16_b)', size101, [size101]u8{}.len, [(int(~(u8_a + i16_b)) & 1023) + 1]u8{}.len, stored101, [stored101]u8{}.len) // #101
	c.compare('~(u8_a + i16_b)', size101, value_101()) // #101
	c.compare('stored ~(u8_a + i16_b)', stored101, from_copy_101()) // #101
	c.check('~(u8_a + u32_b)', size102, [size102]u8{}.len, [(int(~(u8_a + u32_b)) & 1023) + 1]u8{}.len, stored102, [stored102]u8{}.len) // #102
	c.compare('~(u8_a + u32_b)', size102, value_102()) // #102
	c.compare('stored ~(u8_a + u32_b)', stored102, from_copy_102()) // #102
	c.check('~(u8_a + lit_b)', size103, [size103]u8{}.len, [(int(~(u8_a + lit_b)) & 1023) + 1]u8{}.len, stored103, [stored103]u8{}.len) // #103
	c.compare('~(u8_a + lit_b)', size103, value_103()) // #103
	c.compare('stored ~(u8_a + lit_b)', stored103, from_copy_103()) // #103
	c.check('~(u16_a + i8_b)', size104, [size104]u8{}.len, [(int(~(u16_a + i8_b)) & 1023) + 1]u8{}.len, stored104, [stored104]u8{}.len) // #104
	c.compare('~(u16_a + i8_b)', size104, value_104()) // #104
	c.compare('stored ~(u16_a + i8_b)', stored104, from_copy_104()) // #104
	c.check('~(u16_a + u8_b)', size105, [size105]u8{}.len, [(int(~(u16_a + u8_b)) & 1023) + 1]u8{}.len, stored105, [stored105]u8{}.len) // #105
	c.compare('~(u16_a + u8_b)', size105, value_105()) // #105
	c.compare('stored ~(u16_a + u8_b)', stored105, from_copy_105()) // #105
	c.check('~(u16_a + i16_b)', size106, [size106]u8{}.len, [(int(~(u16_a + i16_b)) & 1023) + 1]u8{}.len, stored106, [stored106]u8{}.len) // #106
	c.compare('~(u16_a + i16_b)', size106, value_106()) // #106
	c.compare('stored ~(u16_a + i16_b)', stored106, from_copy_106()) // #106
	c.check('~(u16_a + u32_b)', size107, [size107]u8{}.len, [(int(~(u16_a + u32_b)) & 1023) + 1]u8{}.len, stored107, [stored107]u8{}.len) // #107
	c.compare('~(u16_a + u32_b)', size107, value_107()) // #107
	c.compare('stored ~(u16_a + u32_b)', stored107, from_copy_107()) // #107
	c.check('~(u16_a + lit_b)', size108, [size108]u8{}.len, [(int(~(u16_a + lit_b)) & 1023) + 1]u8{}.len, stored108, [stored108]u8{}.len) // #108
	c.compare('~(u16_a + lit_b)', size108, value_108()) // #108
	c.compare('stored ~(u16_a + lit_b)', stored108, from_copy_108()) // #108
	c.check('~(u32_a + i8_b)', size109, [size109]u8{}.len, [(int(~(u32_a + i8_b)) & 1023) + 1]u8{}.len, stored109, [stored109]u8{}.len) // #109
	c.compare('~(u32_a + i8_b)', size109, value_109()) // #109
	c.compare('stored ~(u32_a + i8_b)', stored109, from_copy_109()) // #109
	c.check('~(u32_a + u8_b)', size110, [size110]u8{}.len, [(int(~(u32_a + u8_b)) & 1023) + 1]u8{}.len, stored110, [stored110]u8{}.len) // #110
	c.compare('~(u32_a + u8_b)', size110, value_110()) // #110
	c.compare('stored ~(u32_a + u8_b)', stored110, from_copy_110()) // #110
	c.check('~(u32_a + i16_b)', size111, [size111]u8{}.len, [(int(~(u32_a + i16_b)) & 1023) + 1]u8{}.len, stored111, [stored111]u8{}.len) // #111
	c.compare('~(u32_a + i16_b)', size111, value_111()) // #111
	c.compare('stored ~(u32_a + i16_b)', stored111, from_copy_111()) // #111
	c.check('~(u32_a + u32_b)', size112, [size112]u8{}.len, [(int(~(u32_a + u32_b)) & 1023) + 1]u8{}.len, stored112, [stored112]u8{}.len) // #112
	c.compare('~(u32_a + u32_b)', size112, value_112()) // #112
	c.compare('stored ~(u32_a + u32_b)', stored112, from_copy_112()) // #112
	c.check('~(u32_a + lit_b)', size113, [size113]u8{}.len, [(int(~(u32_a + lit_b)) & 1023) + 1]u8{}.len, stored113, [stored113]u8{}.len) // #113
	c.compare('~(u32_a + lit_b)', size113, value_113()) // #113
	c.compare('stored ~(u32_a + lit_b)', stored113, from_copy_113()) // #113
	c.check('~(lit_a + i8_b)', size114, [size114]u8{}.len, [(int(~(lit_a + i8_b)) & 1023) + 1]u8{}.len, stored114, [stored114]u8{}.len) // #114
	c.compare('~(lit_a + i8_b)', size114, value_114()) // #114
	c.compare('stored ~(lit_a + i8_b)', stored114, from_copy_114()) // #114
	c.check('~(lit_a + u8_b)', size115, [size115]u8{}.len, [(int(~(lit_a + u8_b)) & 1023) + 1]u8{}.len, stored115, [stored115]u8{}.len) // #115
	c.compare('~(lit_a + u8_b)', size115, value_115()) // #115
	c.compare('stored ~(lit_a + u8_b)', stored115, from_copy_115()) // #115
	c.check('~(lit_a + i16_b)', size116, [size116]u8{}.len, [(int(~(lit_a + i16_b)) & 1023) + 1]u8{}.len, stored116, [stored116]u8{}.len) // #116
	c.compare('~(lit_a + i16_b)', size116, value_116()) // #116
	c.compare('stored ~(lit_a + i16_b)', stored116, from_copy_116()) // #116
	c.check('~(lit_a + u32_b)', size117, [size117]u8{}.len, [(int(~(lit_a + u32_b)) & 1023) + 1]u8{}.len, stored117, [stored117]u8{}.len) // #117
	c.compare('~(lit_a + u32_b)', size117, value_117()) // #117
	c.compare('stored ~(lit_a + u32_b)', stored117, from_copy_117()) // #117
	c.check('~(lit_a + lit_b)', size118, [size118]u8{}.len, [(int(~(lit_a + lit_b)) & 1023) + 1]u8{}.len, stored118, [stored118]u8{}.len) // #118
	c.compare('~(lit_a + lit_b)', size118, value_118()) // #118
	c.compare('stored ~(lit_a + lit_b)', stored118, from_copy_118()) // #118
	c.check('~(sum_a + i8_b)', size119, [size119]u8{}.len, [(int(~(sum_a + i8_b)) & 1023) + 1]u8{}.len, stored119, [stored119]u8{}.len) // #119
	c.compare('~(sum_a + i8_b)', size119, value_119()) // #119
	c.compare('stored ~(sum_a + i8_b)', stored119, from_copy_119()) // #119
}

fn part4(mut c Counter) {
	c.check('~(sum_a + u8_b)', size120, [size120]u8{}.len, [(int(~(sum_a + u8_b)) & 1023) + 1]u8{}.len, stored120, [stored120]u8{}.len) // #120
	c.compare('~(sum_a + u8_b)', size120, value_120()) // #120
	c.compare('stored ~(sum_a + u8_b)', stored120, from_copy_120()) // #120
	c.check('~(sum_a + i16_b)', size121, [size121]u8{}.len, [(int(~(sum_a + i16_b)) & 1023) + 1]u8{}.len, stored121, [stored121]u8{}.len) // #121
	c.compare('~(sum_a + i16_b)', size121, value_121()) // #121
	c.compare('stored ~(sum_a + i16_b)', stored121, from_copy_121()) // #121
	c.check('~(sum_a + u32_b)', size122, [size122]u8{}.len, [(int(~(sum_a + u32_b)) & 1023) + 1]u8{}.len, stored122, [stored122]u8{}.len) // #122
	c.compare('~(sum_a + u32_b)', size122, value_122()) // #122
	c.compare('stored ~(sum_a + u32_b)', stored122, from_copy_122()) // #122
	c.check('~(sum_a + lit_b)', size123, [size123]u8{}.len, [(int(~(sum_a + lit_b)) & 1023) + 1]u8{}.len, stored123, [stored123]u8{}.len) // #123
	c.compare('~(sum_a + lit_b)', size123, value_123()) // #123
	c.compare('stored ~(sum_a + lit_b)', stored123, from_copy_123()) // #123
}

fn main() {
	mut c := Counter{}
	part0(mut c)
	part1(mut c)
	part2(mut c)
	part3(mut c)
	part4(mut c)
	println('different lengths: ${c.lengths}')
	eprintln('different functions: ${c.functions}')
}
