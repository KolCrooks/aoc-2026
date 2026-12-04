import os;

fn min_pattern_len(barcode: u8[:]) -> i64 {
    var scratch: u8[..] = [..barcode.len];
    for bar_len in 1..barcode.len {
        var found = true;
        scratch.clear();
        scratch.append(barcode[..bar_len]);
        for c, i in barcode {
            if c == '?' {
                continue;
            }

            let pidx = i % bar_len;
            if scratch[pidx] != c {
                if scratch[pidx] == '?' {
                    scratch[pidx] = c;
                    continue;
                }
                found = false;
                break;
            }
        }
        if found {
            return bar_len
        };
    }

    return barcode.len;
}

let test = """
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
""";

fn main() {
    // let barcodes = test;
    let barcodes: u8[>..] = [];
    read_file("./input", barcodes);

    var total_p1 = 0;
    each_split(barcodes, '\n') {
        total_p1 += min_pattern_len(it);
    }
    print("total p1=", total_p1);
    var total_p2 = min_pattern_len(barcodes.filter() {it != '\n'});
    print("total p2=", total_p2);
}
