;;; GNU Guix --- Functional package management for GNU
;;; Copyright © 2025 Hilton Chain <hako@ultrarare.space>
;;; Copyright © 2026 Daniel Khodabakhsh <d@niel.khodabakh.sh>
;;;
;;; This file is part of GNU Guix.
;;;
;;; GNU Guix is free software; you can redistribute it and/or modify it
;;; under the terms of the GNU General Public License as published by
;;; the Free Software Foundation; either version 3 of the License, or (at
;;; your option) any later version.
;;;
;;; GNU Guix is distributed in the hope that it will be useful, but
;;; WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;;; GNU General Public License for more details.
;;;
;;; You should have received a copy of the GNU General Public License
;;; along with GNU Guix.  If not, see <http://www.gnu.org/licenses/>.

(define-module (lotus-rde packages rust-crates)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix git-download)
  #:use-module (guix build-system cargo)
  #:use-module ((gnu packages rust-sources) #:prefix package:)
  #:use-module (gnu packages rust-crates)
  #:export (lookup-cargo-inputs))



(let ((src (resolve-module '(gnu packages rust-crates)))
      (dst (current-module)))
  (module-for-each
   (lambda (sym var)
     (module-define! dst sym (variable-ref var))
     (module-export! dst (list sym)))
   src))


(define rust-abnf-core-0.6.1
  (crate-source "abnf-core" "0.6.1"
                "179sz3ssr7p5cpp2abvs6ivvpc4qir6k86siy2sykxp0jpj1f8ai"))

(define rust-accesskit-0.25.2
  (crate-source "accesskit" "0.25.2"
                "1gjin3fwx41nyp84x5y88lwzvwnr92yx5llyqxl5bzf550fkv22f"))

(define rust-addr2line-0.25.1
  (crate-source "addr2line" "0.25.1"
                "0jwb96gv17vdr29hbzi0ha5q6jkpgjyn7rjlg5nis65k41rk0p8v"))

(define rust-addr2line-0.27.1
  (crate-source "addr2line" "0.27.1"
                "1m192k4g1n77m8vwm8iqs6ppf8vbn9k5n03lyyqif5pbj1w1frz5"))

(define rust-adler2-2.0.1
  (crate-source "adler2" "2.0.1"
                "1ymy18s9hs7ya1pjc9864l30wk8p2qfqdi7mhhcc5nfakxbij09j"))

(define rust-aead-0.5.2
  (crate-source "aead" "0.5.2"
                "1c32aviraqag7926xcb9sybdm36v5vh9gnxpn4pxdwjc50zl28ni"))

(define rust-aes-0.8.4
  (crate-source "aes" "0.8.4"
                "1853796anlwp4kqim0s6wm1srl4ib621nm0cl2h3c8klsjkgfsdi"))

(define rust-aes-0.9.4
  (crate-source "aes" "0.9.4"
                "1labw01pbfwqc8f62k01ppmmdq403si0ifk8ajs1bl20finw63zw"))

(define rust-aes-gcm-0.10.3
  (crate-source "aes-gcm" "0.10.3"
                "1lgaqgg1gh9crg435509lqdhajg1m2vgma6f7fdj1qa2yyh10443"))

(define rust-ahash-0.7.8
  (crate-source "ahash" "0.7.8"
                "1y9014qsy6gs9xld4ch7a6xi9bpki8vaciawxq4p75d8qvh7f549"))

(define rust-ahash-0.8.12
  (crate-source "ahash" "0.8.12"
                "0xbsp9rlm5ki017c0w6ay8kjwinwm8knjncci95mii30rmwz25as"))

(define rust-ahash-0.8.17
  (crate-source "ahash" "0.8.17"
                "0q4qj04c25239chnd63x078y7q8lmi25zlksav76kf2xxf8jwazf"))

(define rust-aho-corasick-1.1.4
  (crate-source "aho-corasick" "1.1.4"
                "00a32wb2h07im3skkikc495jvncf62jl6s96vwc7bhi70h9imlyx"))

(define rust-aho-corasick-1.1.5
  (crate-source "aho-corasick" "1.1.5"
                "1fhjkp2nbs7gg4y1b68hpc8028rpax8aiscfh9b60q78m4pn90n9"))

(define rust-aliasable-0.1.3
  (crate-source "aliasable" "0.1.3"
                "1z8548zdjlm4ps1k0d7x68lfdyji02crwcc9rw3q3bb106f643r5"))

(define rust-aligned-0.4.3
  (crate-source "aligned" "0.4.3"
                "1186lhb3gb4x6spzw7ff0zcraa8cr9zqk4ldpm5g1vb2ijc0higf"))

(define rust-aligned-vec-0.6.4
  (crate-source "aligned-vec" "0.6.4"
                "16vnf78hvfix5cwzd5xs5a2g6afmgb4h7n6yfsc36bv0r22072fw"))

(define rust-alloca-0.4.0
  (crate-source "alloca" "0.4.0"
                "1x6p4387rz6j7h342kp3b7bgvqzyl9mibf959pkfk9xflrgd19z5"))

(define rust-allocator-api2-0.2.21
  (crate-source "allocator-api2" "0.2.21"
                "08zrzs022xwndihvzdn78yqarv2b9696y67i6h78nla3ww87jgb8"))

(define rust-allocator-api2-0.2.22
  (crate-source "allocator-api2" "0.2.22"
                "05504n260ykbrm1ppwp4n26facx4ifs7x2vpvp6b29z8ybd15cjp"))

(define rust-android-activity-0.6.2
  (crate-source "android-activity" "0.6.2"
                "1apv3xrdnmk7pdgnf1nahza3h21v9frrfb2njmvzk0phy8xkna9r"))

(define rust-android-system-properties-0.1.5
  (crate-source "android_system_properties" "0.1.5"
                "04b3wrz12837j7mdczqd95b732gw5q7q66cv4yn4646lvccp57l1"))

(define rust-android-system-properties-0.1.6
  (crate-source "android_system_properties" "0.1.6"
                "1g3z4ga15a9022vbgi31qqyb7pgk23saq7xfarn6yslpr54ic8mf"))

(define rust-android-system-properties-0.1.7
  (crate-source "android_system_properties" "0.1.7"
                "03sdp7zl3i4v00mrqk6k6h64vahc30iivvrwknwg87qchs5xsk90"))

(define rust-anes-0.1.6
  (crate-source "anes" "0.1.6"
                "16bj1ww1xkwzbckk32j2pnbn5vk6wgsl3q4p3j9551xbcarwnijb"))

(define rust-annotate-snippets-0.11.5
  (crate-source "annotate-snippets" "0.11.5"
                "1i1bmr5vy957l8fvivj9x1xs24np0k56rdgwj0bxqk45b2p8w3ki"))

(define rust-anstream-1.0.0
  (crate-source "anstream" "1.0.0"
                "13d2bj0xfg012s4rmq44zc8zgy1q8k9yp7yhvfnarscnmwpj2jl2"))

(define rust-anstream-1.0.1
  (crate-source "anstream" "1.0.1"
                "1sw8y7arvc7fhn770i2b1x53pkp25y50gwayl7h135k2jk79gh45"))

(define rust-anstyle-1.0.14
  (crate-source "anstyle" "1.0.14"
                "0030szmgj51fxkic1hpakxxgappxzwm6m154a3gfml83lq63l2wl"))

(define rust-anstyle-1.0.15
  (crate-source "anstyle" "1.0.15"
                "1mxkpqqgz4ww5222pnsjlai5l3grq8jz87z5fdwfyarm9cs9wykc"))

(define rust-anstyle-parse-1.0.0
  (crate-source "anstyle-parse" "1.0.0"
                "03hkv2690s0crssbnmfkr76kw1k7ah2i6s5amdy9yca2n8w7zkjj"))

(define rust-anstyle-parse-1.0.1
  (crate-source "anstyle-parse" "1.0.1"
                "1h8d9p3zc6f1g9qzlx3nycn27ml1riag87fwgap4m2qqs8iilmx0"))

(define rust-anstyle-query-1.1.5
  (crate-source "anstyle-query" "1.1.5"
                "1p6shfpnbghs6jsa0vnqd8bb8gd7pjd0jr7w0j8jikakzmr8zi20"))

(define rust-anstyle-query-1.1.6
  (crate-source "anstyle-query" "1.1.6"
                "0zxaxk176y1nhqgpdlinrpmr1s05jq33pcs7qiwciagz0nfwz9bn"))

(define rust-anstyle-wincon-3.0.11
  (crate-source "anstyle-wincon" "3.0.11"
                "0zblannm70sk3xny337mz7c6d8q8i24vhbqi42ld8v7q1wjnl7i9"))

(define rust-anstyle-wincon-3.0.12
  (crate-source "anstyle-wincon" "3.0.12"
                "08a2hgf1c3xlj2lrs0lyjrnfgwcgml1dmm497n1fyk6qnb0h0b9c"))

(define rust-anyhow-1.0.102
  (crate-source "anyhow" "1.0.102"
                "0b447dra1v12z474c6z4jmicdmc5yxz5bakympdnij44ckw2s83z"))

(define rust-anyhow-1.0.104
  (crate-source "anyhow" "1.0.104"
                "0w34jjcm02p5g9kvsjr1dvpw0zs2fi7igi6nr414fkm5gz85w2ik"))

(define rust-anyhow-1.0.105
  (crate-source "anyhow" "1.0.105"
                "00nrrzik3z7jyc4x4ga1mkhp31j19lfx9yjwkbb86mmqi70k3f9c"))

(define rust-arbitrary-1.4.2
  (crate-source "arbitrary" "1.4.2"
                "1wcbi4x7i3lzcrkjda4810nqv03lpmvfhb0a85xrq1mbqjikdl63"))

(define rust-arboard-3.7.0
  (crate-source "arboard" "3.7.0"
                "05vr0gvk5fgs6xqf38c6b7mvpa3xdpy594lplmb8fb1ic8z5bfdf"))

(define rust-arg-enum-proc-macro-0.3.4
  (crate-source "arg_enum_proc_macro" "0.3.4"
                "1sjdfd5a8j6r99cf0bpqrd6b160x9vz97y5rysycsjda358jms8a"))

(define rust-array-init-2.1.0
  (crate-source "array-init" "2.1.0"
                "1z0bh6grrkxlbknq3xyipp42rasngi806y92fiddyb2n99lvfqix"))

(define rust-arrayvec-0.7.6
  (crate-source "arrayvec" "0.7.6"
                "0l1fz4ccgv6pm609rif37sl5nv5k6lbzi7kkppgzqzh1vwix20kw"))

(define rust-arrayvec-0.7.8
  (crate-source "arrayvec" "0.7.8"
                "0mmd8lrijbvg1qp4c5zis5dq41a3mjv2rb6bxkyj9kwaw2k6gyyk"))

(define rust-arrayvec-0.7.9
  (crate-source "arrayvec" "0.7.9"
                "0pb7z6bfckqqrznj702y32wclzgi591h3bgk7jg3w4kfs07lm9j7"))

(define rust-arrow-60.2.0
  (crate-source "arrow" "60.2.0"
                "05v2skgys9arqn0g8xq688d3n89p3zlgp0l3i591s4acryc4kbn5"))

(define rust-arrow-arith-60.2.0
  (crate-source "arrow-arith" "60.2.0"
                "099pqpqgh2vydrxix7jsx13za7bkbsv6vikmsjd0dh57k3i0v9g5"))

(define rust-arrow-array-60.2.0
  (crate-source "arrow-array" "60.2.0"
                "15dcinyr6ph3n5zshvrvs0sln6hbxg98yfqy5pnijqh6x20519x7"))

(define rust-arrow-buffer-60.2.0
  (crate-source "arrow-buffer" "60.2.0"
                "069v2xp34lc9gq1ib1vbp0z4a5a240q603212ii5hqi6ypnz4svc"))

(define rust-arrow-cast-60.2.0
  (crate-source "arrow-cast" "60.2.0"
                "12z4qc3z92cyl6d85pd9qd1w2qj3idbnmwvfrm2w4j53vl9ngbgw"))

(define rust-arrow-cmp-60.2.0
  (crate-source "arrow-cmp" "60.2.0"
                "15b6v3gsq68wfc8ymbc5crxqnqp7rpsrp9jpzvfpl7d6j883xqn7"))

(define rust-arrow-data-60.2.0
  (crate-source "arrow-data" "60.2.0"
                "0q1bj0577jc0cn6y5l4gr3njny8g5v2lan5mb2h3zgxrpp5bx9yh"))

(define rust-arrow-ord-60.2.0
  (crate-source "arrow-ord" "60.2.0"
                "1ln1v87ai19dlw1z0k199fzxgb0g4dz1cpk8cymmif5faswmx4x3"))

(define rust-arrow-row-60.2.0
  (crate-source "arrow-row" "60.2.0"
                "1hs31l9siyplznc000v5fdbffd1vsfpr36j6chdklz1d62985bvr"))

(define rust-arrow-schema-60.2.0
  (crate-source "arrow-schema" "60.2.0"
                "0js4j8sq9by1fakqh29543icamfl4ny890vasbh33isw2z278x9y"))

(define rust-arrow-select-60.2.0
  (crate-source "arrow-select" "60.2.0"
                "0g8nxxk8n404f8xa4s16mbzwmv9l7i6aq79dkxdlhjz5aqg5fsld"))

(define rust-arrow-string-60.2.0
  (crate-source "arrow-string" "60.2.0"
                "1fggb8063b01x1c33l0znhrfw5z7aai6zdl9j792yn7hksbnrsyr"))

(define rust-as-raw-xcb-connection-1.0.1
  (crate-source "as-raw-xcb-connection" "1.0.1"
                "0sqgpz2ymv5yx76r5j2npjq2x5qvvqnw0vrs35cyv30p3pfp2m8p"))

(define rust-as-slice-0.2.1
  (crate-source "as-slice" "0.2.1"
                "05j52y1ws8kir5zjxnl48ann0if79sb56p9nm76hvma01r7nnssi"))

(define rust-ashpd-0.10.3
  (crate-source "ashpd" "0.10.3"
                "145j9pa0ni1bizy8r6p7s9c11qxlw644f3q3fwh8rlx1w6z60gfy"))

(define rust-asn1-rs-0.7.2
  (crate-source "asn1-rs" "0.7.2"
                "1n6raa3ak53nhjk98m76vqf0lzwr6nw22p48ivgsbp2gmi83mx5p"))

(define rust-asn1-rs-derive-0.6.0
  (crate-source "asn1-rs-derive" "0.6.0"
                "0b7fpyjs2kyb2i922br5mbg8rml46rihr8qmcpdyj2a93sdy829i"))

(define rust-asn1-rs-impl-0.2.0
  (crate-source "asn1-rs-impl" "0.2.0"
                "1xv56m0wrwix4av3w86sih1nsa5g1dgfz135lz1qdznn5h60a63v"))

(define rust-assert-cmd-2.2.2
  (crate-source "assert_cmd" "2.2.2"
                "19mf415m8qr270g3qjfh1wh51x1rw8k3dgy7am1f0pg488ha58ra"))

(define rust-async-broadcast-0.7.2
  (crate-source "async-broadcast" "0.7.2"
                "0ckmqcwyqwbl2cijk1y4r0vy60i89gqc86ijrxzz5f2m4yjqfnj3"))

(define rust-async-channel-1.9.0
  (crate-source "async-channel" "1.9.0"
                "0dbdlkzlncbibd3ij6y6jmvjd0cmdn48ydcfdpfhw09njd93r5c1"))

(define rust-async-channel-2.5.0
  (crate-source "async-channel" "2.5.0"
                "1ljq24ig8lgs2555myrrjighycpx2mbjgrm3q7lpa6rdsmnxjklj"))

(define rust-async-compression-0.4.54
  (crate-source "async-compression" "0.4.54"
                "060ayjapygha8zjwhncqg02v87l73pyg4hqi9944g560s95j4c8c"))

(define rust-async-executor-1.14.0
  (crate-source "async-executor" "1.14.0"
                "0al1rmxjy7p7r6h50z698q5lwssqs5a2vzmqbazm1z2sv1rgjsy9"))

(define rust-async-fs-2.2.0
  (crate-source "async-fs" "2.2.0"
                "1iclw9970mh4ndb0bd68a6901kqy81rf9yypvf78pvaavy0scd40"))

(define rust-async-imap-0.12.0
  (crate-source "async-imap" "0.12.0"
                "02ppslgwmfd9qsb6sgv34nx4p8sz11lk29hnqmiwq34zdhhqfyzr"))

(define rust-async-io-2.6.0
  (crate-source "async-io" "2.6.0"
                "1z16s18bm4jxlmp6rif38mvn55442yd3wjvdfhvx4hkgxf7qlss5"))

(define rust-async-lock-3.4.2
  (crate-source "async-lock" "3.4.2"
                "04c3xrrdrfrvh9v0ajxrangpy38qi76qq268zslphnxxjqjpy3r9"))

(define rust-async-process-2.5.0
  (crate-source "async-process" "2.5.0"
                "0xfswxmng6835hjlfhv7k0jrfp7czqxpfj6y2s5dsp05q0g94l7w"))

(define rust-async-recursion-1.1.1
  (crate-source "async-recursion" "1.1.1"
                "04ac4zh8qz2xjc79lmfi4jlqj5f92xjvfaqvbzwkizyqd4pl4hrv"))

(define rust-async-signal-0.2.14
  (crate-source "async-signal" "0.2.14"
                "11dlpb15la279r5cazppy18gbk2xzzl60ahzl19m1kr0l2psmdaj"))

(define rust-async-stream-0.3.6
  (crate-source "async-stream" "0.3.6"
                "0xl4zqncrdmw2g6241wgr11dxdg4h7byy6bz3l6si03qyfk72nhb"))

(define rust-async-stream-impl-0.3.6
  (crate-source "async-stream-impl" "0.3.6"
                "0kaplfb5axsvf1gfs2gk6c4zx6zcsns0yf3ssk7iwni7bphlvhn7"))

(define rust-async-task-4.7.1
  (crate-source "async-task" "4.7.1"
                "1pp3avr4ri2nbh7s6y9ws0397nkx1zymmcr14sq761ljarh3axcb"))

(define rust-async-trait-0.1.89
  (crate-source "async-trait" "0.1.89"
                "1fsxxmz3rzx1prn1h3rs7kyjhkap60i7xvi0ldapkvbb14nssdch"))

(define rust-async-trait-0.1.91
  (crate-source "async-trait" "0.1.91"
                "1v3cm8mzg66037wm392p1vsdx0lq8bid6y2ivr7z03lpfx0xqdmf"))

(define rust-async-trait-0.1.92
  (crate-source "async-trait" "0.1.92"
                "0rqn5iga1hlv2lm8xzav1zhar46jb4dvx89i6kfv93kb53maxxl2"))

(define rust-asyncified-0.6.2
  (crate-source "asyncified" "0.6.2"
                "1bncns9168firr5sdm7cy4q9kj3qqj12saqsg5z8ncz74k2z7g6x"))

(define rust-atoi-2.0.0
  (crate-source "atoi" "2.0.0"
                "0a05h42fggmy7h0ajjv6m7z72l924i7igbx13hk9d8pyign9k3gj"))

(define rust-atoi-3.1.1
  (crate-source "atoi" "3.1.1"
                "14x9wl795kbpqfib7j5z9a20g7nw9y0pgfkcxsd9xhakfljkfb6i"))

(define rust-atomic-time-0.2.1
  (crate-source "atomic-time" "0.2.1"
                "0g3zxjfxg9xg8hx2cyj6j95rdqylp3pc31r0i7rj5rn0ha11r0km"))

(define rust-atomic-waker-1.1.2
  (crate-source "atomic-waker" "1.1.2"
                "1h5av1lw56m0jf0fd3bchxq8a30xv0b4wv8s4zkp4s0i7mfvs18m"))

(define rust-auto-palette-0.6.0
  (crate-source "auto-palette" "0.6.0"
                "06rxp92y934aki9kdz37m91dsk11ql27g90aisrkaij8w8gsv5pn"))

(define rust-autocfg-1.5.1
  (crate-source "autocfg" "1.5.1"
                "0lqasy5i30flcgih1b50kvsk6z32g09r1q4ql7q81pj6228jy0zj"))

(define rust-autocfg-1.5.2
  (crate-source "autocfg" "1.5.2"
                "030dfb4w31ca1b63il65p90ay6flh9dklp2dql7zy47jwxx7cz8h"))

(define rust-av-scenechange-0.14.1
  (crate-source "av-scenechange" "0.14.1"
                "1543y7riwcy4mmsgcalxcm3bnb41hvwiqiz774nbj68fq9vischg"))

(define rust-av1-grain-0.2.5
  (crate-source "av1-grain" "0.2.5"
                "1y3p43i5xncbny0pfh8kw09am3l3mgyg82ln65r3f434443xpzcc"))

(define rust-avif-serialize-0.8.9
  (crate-source "avif-serialize" "0.8.9"
                "0f3z55fma6xmdj0a0x15vz91cqisiardrfgbjlwb2q6lyzjqy5z7"))

(define rust-aws-lc-rs-1.17.0
  (crate-source "aws-lc-rs" "1.17.0"
                "003d69lq9qf12bj4j6csy3nrvilwa30yd9x9blx7h1f27vyg3hjy"))

(define rust-aws-lc-sys-0.41.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "aws-lc-sys" "0.41.0"
                "1x735y1qny5v2gzpl928z1ppddb906nl1n8d2yv3mfc5rrwrfbqs"))

(define rust-axum-0.8.9
  (crate-source "axum" "0.8.9"
                "146df5x8dhczm1sp939gr3839220wl6rxc1k65bzc450z72ridii"))

(define rust-axum-core-0.5.6
  (crate-source "axum-core" "0.5.6"
                "1lcjhxysnbc64rh21ag9m9fpiryd1iwcdh9mwxz1yadiswqqziq8"))

(define rust-backtrace-0.3.76
  (crate-source "backtrace" "0.3.76"
                "1mibx75x4jf6wz7qjifynld3hpw3vq6sy3d3c9y5s88sg59ihlxv"))

(define rust-backtrace-0.3.77
  (crate-source "backtrace" "0.3.77"
                "0kyjvr93ss0dj7qhbf63n4h37m7s887i711np0vqaa7k2w125x22"))

(define rust-base16ct-0.2.0
  (crate-source "base16ct" "0.2.0"
                "1kylrjhdzk7qpknrvlphw8ywdnvvg39dizw9622w3wk5xba04zsc"))

(define rust-base64-0.13.1
  (crate-source "base64" "0.13.1"
                "1s494mqmzjb766fy1kqlccgfg2sdcjb6hzbvzqv2jw65fdi5h6wy"))

(define rust-base64-0.21.7
  (crate-source "base64" "0.21.7"
                "0rw52yvsk75kar9wgqfwgb414kvil1gn7mqkrhn9zf1537mpsacx"))

(define rust-base64-0.22.1
  (crate-source "base64" "0.22.1"
                "1imqzgh7bxcikp5vx3shqvw9j09g9ly0xr0jma0q66i52r7jbcvj"))

(define rust-base64-0.23.1
  (crate-source "base64" "0.23.1"
                "19cdw4vh3d8qndbxjmbf6ddvmpicyddg704b4fjxjlchz7ncs1xc"))

(define rust-base64ct-1.8.3
  (crate-source "base64ct" "1.8.3"
                "01nyyyx84bhwrcc168hn47d8gvz2pzpv3y3lmck7mq4hw5vh3x9a"))

(define rust-bigdecimal-0.4.11
  (crate-source "bigdecimal" "0.4.11"
                "0ls69lmy7gs923a9vgpc16j0kxdy2b863pli97zgrpzlrgcg78wg"))

(define rust-binary-layout-4.0.2
  (crate-source "binary-layout" "4.0.2"
                "1d17a5m1qkv2bqnr6l7caz8w1s5d77rnw8pn44sfzasn47dfiiv6"))

(define rust-bindgen-0.72.1
  (crate-source "bindgen" "0.72.1"
                "15bq73y3wd3x3vxh3z3g72hy08zs8rxg1f0i1xsrrd6g16spcdwr"))

(define rust-binrw-0.15.1
  (crate-source "binrw" "0.15.1"
                "0hinmm55qzkax5d2qxsakv9rz4njkl280zn83i6vk2p8hpwracfm"))

(define rust-binrw-0.15.2
  (crate-source "binrw" "0.15.2"
                "13s5fp7f9isf91cb51gw2dpq0x5xp1d1c9bx070qc8i7apaj1lba"))

(define rust-binrw-derive-0.15.1
  (crate-source "binrw_derive" "0.15.1"
                "1b80xqm4n2adiymbzl1zma09a8wrzdhmmzy86a87hssmxq2xl42r"))

(define rust-binrw-derive-0.15.2
  (crate-source "binrw_derive" "0.15.2"
                "02s1h34jjp2al0pbymwhadqmq2hclif73mxsqy1drr5akc72xybd"))

(define rust-bip39-2.2.2
  (crate-source "bip39" "2.2.2"
                "1g6ms446z6f4dza994667vj5irgmzih1x4k3jcijjwi2k0fd7nwh"))

(define rust-bit-field-0.10.3
  (crate-source "bit_field" "0.10.3"
                "1ikhbph4ap4w692c33r8bbv6yd2qxm1q3f64845grp1s6b3l0jqy"))

(define rust-bit-set-0.10.0
  (crate-source "bit-set" "0.10.0"
                "0z8ag0syljqc5i3px4dv4j6jd19xh995pg4yvc4hy1n3dj92zv09"))

(define rust-bit-vec-0.9.1
  (crate-source "bit-vec" "0.9.1"
                "0l9zc1dkjmqykbfx1j14rnfy9rl1pjj5hwjs8j311zn1lby9h5xp"))

(define rust-bitcoin-consensus-encoding-1.1.0
  (crate-source "bitcoin-consensus-encoding" "1.1.0"
                "1jfdb2n5h8g2cxgzqwzzby2q5j8s9fn1nsh7cnj0n9bra9q12wr0"))

(define rust-bitcoin-hashes-0.14.101
  (crate-source "bitcoin_hashes" "0.14.101"
                "18n4w9iq6y9gzdm74r93mcilyj7xijc81j03fkbig20cnjmwg95w"))

(define rust-bitcoin-internals-0.6.0
  (crate-source "bitcoin-internals" "0.6.0"
                "19czhvl4i8wvgh299m9fi3ql38k5rv74hhrfc778sslr6b7z8wym"))

(define rust-bitcoin-io-0.1.101
  (crate-source "bitcoin-io" "0.1.101"
                "0y6blijdavjv50d5f720ymk99y2hv32fn68q7jfwa6lx6qvf0pdv"))

(define rust-bitflags-1.3.2
  (crate-source "bitflags" "1.3.2"
                "12ki6w8gn1ldq7yz9y680llwk5gmrhrzszaa17g1sbrw2r2qvwxy"))

(define rust-bitflags-2.11.1
  (crate-source "bitflags" "2.11.1"
                "1cvqijg3rvwgis20a66vfdxannjsxfy5fgjqkaq3l13gyfcj4lf4"))

(define rust-bitflags-2.13.1
  (crate-source "bitflags" "2.13.1"
                "1nl76mpykmwmb8rq1l5vw1azdh1wvxdrnsk4sy3rdrzx01nvg25m"))

(define rust-bitflags-2.13.2
  (crate-source "bitflags" "2.13.2"
                "01hbgjwvid66850fzi76mvn5f2bqycx6sf165ng1kfjqq9bl1v9x"))

(define rust-bitstream-io-4.10.0
  (crate-source "bitstream-io" "4.10.0"
                "07zxcy47l51k6vsxphzhgcnqyzl21pprs7212687c64s56z01zvy"))

(define rust-bitvec-1.0.1
  (crate-source "bitvec" "1.0.1"
                "173ydyj2q5vwj88k6xgjnfsshs4x9wbvjjv7sm0h36r34hn87hhv"))

(define rust-bitvec-1.1.1
  (crate-source "bitvec" "1.1.1"
                "0dqq44v9877q0xbl4g6aaaf3xhh3m1ca7ag0iy4l17ap5k8w7knx"))

(define rust-block-0.1.6
  (crate-source "block" "0.1.6"
                "16k9jgll25pzsq14f244q22cdv0zb4bqacldg3kx6h89d7piz30d"))

(define rust-block-buffer-0.10.4
  (crate-source "block-buffer" "0.10.4"
                "0w9sa2ypmrsqqvc20nhwr75wbb5cjr4kkyhpjm1z1lv2kdicfy1h"))

(define rust-block-buffer-0.12.0
  (crate-source "block-buffer" "0.12.0"
                "1glh8w49a7cj0wlkalyn9j605jzf2ss0lg8dqq5xh8cr2q451lyd"))

(define rust-block-buffer-0.12.2
  (crate-source "block-buffer" "0.12.2"
                "1myzf1ngq2j8awk0l42f02xf5pfwni1r6nkrzq3aci0br5q35xxh"))

(define rust-block-padding-0.4.2
  (crate-source "block-padding" "0.4.2"
                "12q66364a5j80iqsi9jg8c447xp7inavmd1qlkw96kpg4b81s3vi"))

(define rust-block2-0.5.1
  (crate-source "block2" "0.5.1"
                "0pyiha5his2grzqr3mynmq244laql2j20992i59asp0gy7mjw4rc"))

(define rust-block2-0.6.2
  (crate-source "block2" "0.6.2"
                "1xcfllzx6c3jc554nmb5qy6xmlkl6l6j5ib4wd11800n0n3rvsyd"))

(define rust-blocking-1.6.2
  (crate-source "blocking" "1.6.2"
                "08bz3f9agqlp3102snkvsll6wc9ag7x5m1xy45ak2rv9pq18sgz8"))

(define rust-borsh-1.6.1
  (crate-source "borsh" "1.6.1"
                "0nhqivq6rp7318hcns1rf25gpsdd7wvwhbxpzblpspasjpwf7lfg"))

(define rust-borsh-1.9.0
  (crate-source "borsh" "1.9.0"
                "01k79j9rlczbrvdpkk9nlz8svjjjbp7alxrhgkgzrn3n5544l7wa"))

(define rust-borsh-derive-1.6.1
  (crate-source "borsh-derive" "1.6.1"
                "0nfa63arbgl7f5ga1ycl1w35abszjwjrkr35g5d1s44r6q4drkxz"))

(define rust-borsh-derive-1.9.0
  (crate-source "borsh-derive" "1.9.0"
                "1ia45yi36jcyjlzkickc6n3sz2m7w3x0g4difnmdg7pl0219x9mi"))

(define rust-bounded-static-0.8.0
  (crate-source "bounded-static" "0.8.0"
                "08ck16yyfpmhbzwhik8nif6n7bgr6gkfnpjxzg53pd29m8yr1sqb"))

(define rust-bounded-static-derive-0.8.0
  (crate-source "bounded-static-derive" "0.8.0"
                "1yhv26kijlv27br1j67rj2ilck0kgbj7zybm96hpmmg54w70bbz0"))

(define rust-bs58-0.5.1
  (crate-source "bs58" "0.5.1"
                "1x3v51n5n2s3l0rgrsn142akdf331n2qsa75pscw71fi848vm25z"))

(define rust-bson-3.1.0
  (crate-source "bson" "3.1.0"
                "132iga3bjdfiyibn8jbf5lpghmx0v2bvz5mgf8wkaiag9ilhkwdk"))

(define rust-bstr-1.12.1
  (crate-source "bstr" "1.12.1"
                "1arc1v7h5l86vd6z76z3xykjzldqd5icldn7j9d3p7z6x0d4w133"))

(define rust-bufstream-0.1.4
  (crate-source "bufstream" "0.1.4"
                "1j7f52rv73hd1crzrrfb9dr50ccmi3hb1ybd6s5dyg6jmllqkqs0"))

(define rust-built-0.8.1
  (crate-source "built" "0.8.1"
                "1saq332pd6g3svvc9ah8myjpfvgqlzl2ksb1ypp3976kjcfm63jw"))

(define rust-bumpalo-3.20.3
  (crate-source "bumpalo" "3.20.3"
                "0jc6va3nwcqikm7chnpdv1s87my3gs2j7g1sc7g3k91brg3arxbj"))

(define rust-bumpalo-3.20.4
  (crate-source "bumpalo" "3.20.4"
                "1nrq69ym33pmydashsxw1447a0r3v1q87drch9xzpchyzmkcz847"))

(define rust-byte-unit-5.2.0
  (crate-source "byte-unit" "5.2.0"
                "13f5yivhwpw7gv39nkq5wxj2yps5wvm4zifg3drbh7wnwaj4fvcc"))

(define rust-byte-unit-5.2.6
  (crate-source "byte-unit" "5.2.6"
                "0aqma6slf64qk7nn573wfhcmgj2ipb9pc2a6agy4q6cngrpxa6f7"))

(define rust-bytecheck-0.6.12
  (crate-source "bytecheck" "0.6.12"
                "1hmipv4yyxgbamcbw5r65wagv9khs033v9483s9kri9sw9ycbk93"))

(define rust-bytecheck-derive-0.6.12
  (crate-source "bytecheck_derive" "0.6.12"
                "0ng6230brd0hvqpbgcx83inn74mdv3abwn95x515bndwkz90dd1x"))

(define rust-bytemuck-1.25.0
  (crate-source "bytemuck" "1.25.0"
                "1v1z32igg9zq49phb3fra0ax5r2inf3aw473vldnm886sx5vdvy8"))

(define rust-bytemuck-1.25.2
  (crate-source "bytemuck" "1.25.2"
                "15rp2m7j7kq22s76cbjwmrkd5r8lvacnm0mnrj013cnzka22x0wm"))

(define rust-bytemuck-derive-1.12.1
  (crate-source "bytemuck_derive" "1.12.1"
                "17379imphax0d85jzkc50acw746mw89hjbrxqxlw1wmnhxjqj7va"))

(define rust-byteorder-1.5.0
  (crate-source "byteorder" "1.5.0"
                "0jzncxyf404mwqdbspihyzpkndfgda450l0893pz5xj685cg5l0z"))

(define rust-byteorder-1.5.1
  (crate-source "byteorder" "1.5.1"
                "05n8g7cr2y6x9cv0q4vidixq841wwzgrgj4dmz3lgxdrqfm0gyrl"))

(define rust-byteorder-lite-0.1.0
  (crate-source "byteorder-lite" "0.1.0"
                "15alafmz4b9az56z6x7glcbcb6a8bfgyd109qc3bvx07zx4fj7wg"))

(define rust-bytes-1.11.1
  (crate-source "bytes" "1.11.1"
                "0czwlhbq8z29wq0ia87yass2mzy1y0jcasjb8ghriiybnwrqfx0y"))

(define rust-bytes-1.12.1
  (crate-source "bytes" "1.12.1"
                "017z19dpg4f942h051m7bpnzcgng042hhcpd7bmg7bjjqd42lrgw"))

(define rust-bytes-1.12.2
  (crate-source "bytes" "1.12.2"
                "0z6xjs7a66qmhag9nlvv8m4wnk370c8cg8l4qqr8fbay06yzwvbp"))

(define rust-cairo-rs-0.22.0
  (crate-source "cairo-rs" "0.22.0"
                "15fb1m9vlsni37g9qwqgmag7s69f3bplylm0v567901lg6mdkj2w"))

(define rust-cairo-sys-rs-0.22.0
  (crate-source "cairo-sys-rs" "0.22.0"
                "0m3dnyax3l8nwypc2lzzd41bbfrjxykbd39bw2p5yzq42dbrid7q"))

(define rust-calloop-0.13.0
  (crate-source "calloop" "0.13.0"
                "1v5zgidnhsyml403rzr7vm99f8q6r5bxq5gxyiqkr8lcapwa57dr"))

(define rust-calloop-wayland-source-0.3.0
  (crate-source "calloop-wayland-source" "0.3.0"
                "086x5mq16prrcwd9k6bw9an0sp8bj9l5daz4ziz5z4snf2c6m9lm"))

(define rust-cast-0.3.0
  (crate-source "cast" "0.3.0"
                "1dbyngbyz2qkk0jn2sxil8vrz3rnpcj142y184p9l4nbl9radcip"))

(define rust-cbc-0.2.1
  (crate-source "cbc" "0.2.1"
                "15l8zvdhfazl994ijjww6b8z0p4a7jrqhb44xc5ixlc8bzpcjbff"))

(define rust-cc-1.11.3
  (crate-source "cc" "1.11.3"
                "0sgskgkiv1502hz51s6hd125a1jayb0dyv6aw1f38s5kmliy1w02"))

(define rust-cc-1.14.0
  (crate-source "cc" "1.14.0"
                "1jczkyxhhxcziakj06cjjzira10k9lpncdsfcj3mbjwvgw23pj72"))

(define rust-cc-1.2.63
  (crate-source "cc" "1.2.63"
                "0zy2bqc4nvj6bv2cipx4h4bn65wf1zqf1fw1hsh64mmvg1hh2vjm"))

(define rust-cc-1.4.0
  (crate-source "cc" "1.4.0"
                "1fc26n76n7gr37m2q0xw5l8jpn4sd33hvyppmwhv6v4fcyxq3pas"))

(define rust-cc-1.4.2
  (crate-source "cc" "1.4.2"
                "0zi7dyd4jaflww22jd3701869jrv4p47f9xlslw7h60pk4a2w9jx"))

(define rust-cexpr-0.6.0
  (crate-source "cexpr" "0.6.0"
                "0rl77bwhs5p979ih4r0202cn5jrfsrbgrksp40lkfz5vk1x3ib3g"))

(define rust-cfg-aliases-0.2.1
  (crate-source "cfg_aliases" "0.2.1"
                "092pxdc1dbgjb6qvh83gk56rkic2n2ybm4yvy76cgynmzi3zwfk1"))

(define rust-cfg-aliases-0.2.2
  (crate-source "cfg_aliases" "0.2.2"
                "09rm3dv28gbsal7w6q76lg2nfyn8wp789ska9b8vr1w750xfhygh"))

(define rust-cfg-expr-0.20.8
  (crate-source "cfg-expr" "0.20.8"
                "0z4r6l4936g1c1s27ryvjdy5pjij6sfvs3myk3hji9dgpi13asgv"))

(define rust-cfg-if-1.0.4
  (crate-source "cfg-if" "1.0.4"
                "008q28ajc546z5p2hcwdnckmg0hia7rnx52fni04bwqkzyrghc4k"))

(define rust-cfg-if-1.0.5
  (crate-source "cfg-if" "1.0.5"
                "0026j56901nzjraap3da0a8njw42j66zcxnn6s2s9aa5bcblhxjf"))

(define rust-cgl-0.3.2
  (crate-source "cgl" "0.3.2"
                "1zs7skrsyrsm759vfy2cygkx52fx91b567a12bpaz1sf4d8hbv8c"))

(define rust-chacha20-0.10.0
  (crate-source "chacha20" "0.10.0"
                "00bn2rn8l68qvlq93mhq7b4ns4zy9qbjsyjbb9kljgl4hqr9i3bg"))

(define rust-chacha20-0.10.1
  (crate-source "chacha20" "0.10.1"
                "108aajbvs3rwl4d0pdvq3p8ydy4pwh0rxy2z265ynwkflrmla96m"))

(define rust-chacha20-0.10.2
  (crate-source "chacha20" "0.10.2"
                "01hvvbgdmqkcgs2s4f12s9wa5h2gbq05rqvypv61azlwd55mxhv5"))

(define rust-chacha20-0.9.1
  (crate-source "chacha20" "0.9.1"
                "0678wipx6kghp71hpzhl2qvx80q7caz3vm8vsvd07b1fpms3yqf3"))

(define rust-chacha20poly1305-0.10.1
  (crate-source "chacha20poly1305" "0.10.1"
                "0dfwq9ag7x7lnd0znafpcn8h7k4nfr9gkzm0w7sc1lcj451pkk8h"))

(define rust-charset-0.1.5
  (crate-source "charset" "0.1.5"
                "0zkwcw525qwcqsdf74l9d2r6m69yxfxb4kgywp3q9fklgjq2gygi"))

(define rust-chrono-0.4.44
  (crate-source "chrono" "0.4.44"
                "1c64mk9a235271j5g3v4zrzqqmd43vp9vki7vqfllpqf5rd0fwy6"))

(define rust-chrono-0.4.45
  (crate-source "chrono" "0.4.45"
                "09rkcgk6is2sdhqs9142zv8xqnj8ryx8m9hknllqwyv9wxi9x9qs"))

(define rust-chrono-0.4.46
  (crate-source "chrono" "0.4.46"
                "1jz8q5rw11fxdf8wk3rymvkrd2s93b0815zfm35m8zljh0c84cal"))

(define rust-ciborium-0.2.2
  (crate-source "ciborium" "0.2.2"
                "03hgfw4674im1pdqblcp77m7rc8x2v828si5570ga5q9dzyrzrj2"))

(define rust-ciborium-io-0.2.2
  (crate-source "ciborium-io" "0.2.2"
                "0my7s5g24hvp1rs1zd1cxapz94inrvqpdf1rslrvxj8618gfmbq5"))

(define rust-ciborium-ll-0.2.2
  (crate-source "ciborium-ll" "0.2.2"
                "1n8g4j5rwkfs3rzfi6g1p7ngmz6m5yxsksryzf5k72ll7mjknrjp"))

(define rust-cipher-0.4.4
  (crate-source "cipher" "0.4.4"
                "1b9x9agg67xq5nq879z66ni4l08m6m3hqcshk37d4is4ysd3ngvp"))

(define rust-cipher-0.5.2
  (crate-source "cipher" "0.5.2"
                "0v7sic43nmz4rgql62wmxq0z63s80gnmd0w5q1vlhw6djcn2mkz8"))

(define rust-cipher-0.5.3
  (crate-source "cipher" "0.5.3"
                "1dc8myzxszznkzng5fnq530hf72kdrmc5js0pxmrp3ivja9ckd25"))

(define rust-clang-sys-1.8.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "clang-sys" "1.8.1"
                "1x1r9yqss76z8xwpdanw313ss6fniwc1r7dzb5ycjn0ph53kj0hb"))

(define rust-clap-4.6.1
  (crate-source "clap" "4.6.1"
                "0lcf88l7vlg796rrqr7wipbbmfa5sgsgx4211b7xmxxv8dz13nqx"))

(define rust-clap-4.6.10
  (crate-source "clap" "4.6.10"
                "1cq4kgcrk7rxk74fknr0ys7llhhr5xsn2lz1gsashg41cslnq1jh"))

(define rust-clap-4.6.6
  (crate-source "clap" "4.6.6"
                "1jmx5z8d6jbvxdz6dybh599s4rd7ns6sl90p2rrdga09yh3pwg27"))

(define rust-clap-builder-4.6.0
  (crate-source "clap_builder" "4.6.0"
                "17q6np22yxhh5y5v53y4l31ps3hlaz45mvz2n2nicr7n3c056jki"))

(define rust-clap-builder-4.6.10
  (crate-source "clap_builder" "4.6.10"
                "141m6d4mgr6rn7bkiv146b6ffqs4vy4a77z0hk6b7vzldv4rgvd0"))

(define rust-clap-builder-4.6.6
  (crate-source "clap_builder" "4.6.6"
                "12cqg25zpjc3k82cpqa2v9h7s3vk1vydpgnwl8lfg6lfm2jzwj3v"))

(define rust-clap-derive-4.6.1
  (crate-source "clap_derive" "4.6.1"
                "1acpz49hi00iv9jkapixjzcv7s51x8qkfaqscjm36rqgf428dkpj"))

(define rust-clap-derive-4.6.4
  (crate-source "clap_derive" "4.6.4"
                "0qd0v7pa2arwxjjinmjim6xrjy61bc28m1yryhc7zjjssswx44nh"))

(define rust-clap-derive-4.6.9
  (crate-source "clap_derive" "4.6.9"
                "1mqc10w212v411pm03kmaiabv71b51g95005qsl9r6wl3zqp9hdl"))

(define rust-clap-lex-1.1.0
  (crate-source "clap_lex" "1.1.0"
                "1ycqkpygnlqnndghhcxjb44lzl0nmgsia64x9581030yifxs7m68"))

(define rust-clap-lex-1.1.2
  (crate-source "clap_lex" "1.1.2"
                "0y9asv286gc92n02i11f5h15h91ljizjx4cz3j5dz8dkfqw1p4p0"))

(define rust-clap-logflag-0.3.0
  (crate-source "clap-logflag" "0.3.0"
                "1bp1448dkxrj7bgc8f9r75y02vzk3w0iwbgi2szlflansf9gya1l"))

(define rust-clipboard-win-5.5.0
  (crate-source "clipboard-win" "5.5.0"
                "0vxznji1ba2kzd5hbxp2b3flf6h4v1fcl95b05y5szrfhg3yyxlv"))

(define rust-cmake-0.1.58
  (crate-source "cmake" "0.1.58"
                "0y06zxw5sv1p5vvpp5rz1qwbrq7ccawrl09nqy5ahx1a5418mxy0"))

(define rust-cmov-0.5.4
  (crate-source "cmov" "0.5.4"
                "0yh22sqdvcdrfbhvnja4kaq5dyklpb4s70w5r6rplfdw4jna17hc"))

(define rust-cobs-0.3.0
  (crate-source "cobs" "0.3.0"
                "18f0kxxa1fqb8pz2dxwssnhsrvhrs5j4p8xllgin5d7h36sn3a8g"))

(define rust-codespan-reporting-0.13.1
  (crate-source "codespan-reporting" "0.13.1"
                "10gnryisncjpfv7wi3jv9mhmrvqz6ksvfzddw3gf99q9k5b1sjdg"))

(define rust-color-0.3.3
  (crate-source "color" "0.3.3"
                "1kwkg01x234a3b4a1mdkw2q57cqa2xym2v6p0hcjp68ngbmwbirf"))

(define rust-color-print-0.3.7
  (crate-source "color-print" "0.3.7"
                "1x5nrpwwl3n8qawdyywiawv4j6yrd6mxjiz04db7sy8334bm9a9s"))

(define rust-color-print-proc-macro-0.3.7
  (crate-source "color-print-proc-macro" "0.3.7"
                "08la26krj5n9rl2c69hk2j711d4yrrza9bjrbbj0fh75xfsqc8b9"))

(define rust-color-quant-1.1.0
  (crate-source "color_quant" "1.1.0"
                "12q1n427h2bbmmm1mnglr57jaz2dj9apk0plcxw7nwqiai7qjyrx"))

(define rust-colorchoice-1.0.5
  (crate-source "colorchoice" "1.0.5"
                "0w75k89hw39p0mnnhlrwr23q50rza1yjki44qvh2mgrnj065a1qx"))

(define rust-colorchoice-1.0.6
  (crate-source "colorchoice" "1.0.6"
                "13inlk6l128nw8r0426fhhqjdg88vjcq53y0z9p5pj1lhjai2zwg"))

(define rust-colored-2.2.0
  (crate-source "colored" "2.2.0"
                "0g6s7j2qayjd7i3sivmwiawfdg8c8ldy0g2kl4vwk1yk16hjaxqi"))

(define rust-colorutils-rs-0.7.6
  (crate-source "colorutils-rs" "0.7.6"
                "1cajfbgh7kzy0a4fvyd3l8jgnyqfbci89bjwvri3clpsaxcc4bvf"))

(define rust-combine-4.6.7
  (crate-source "combine" "4.6.7"
                "1z8rh8wp59gf8k23ar010phgs0wgf5i8cx4fg01gwcnzfn5k0nms"))

(define rust-command-fds-0.3.3
  (crate-source "command-fds" "0.3.3"
                "0gs4x8sjawnxbp3j0ib9a14vpvnnl6bqp7fqvndcvz3r949baq0v"))

(define rust-common-macros-0.1.1
  (crate-source "common_macros" "0.1.1"
                "0dfxc8hn9vam5gdzbwqhjdpa35jd6qrdpy8a1zv3mp77f6fdbxpk"))

(define rust-compression-codecs-0.4.49
  (crate-source "compression-codecs" "0.4.49"
                "0rykxkrcz4lx076ni179k3v9zn3526x9dfp1y3bciqpvi06zqf7r"))

(define rust-compression-core-0.4.34
  (crate-source "compression-core" "0.4.34"
                "0sn32gnrjjwrvqm5aijqgrarar1vcdi7b1fjbn6vyd65xn4xmg9f"))

(define rust-concurrent-queue-2.5.0
  (crate-source "concurrent-queue" "2.5.0"
                "0wrr3mzq2ijdkxwndhf79k952cp4zkz35ray8hvsxl96xrx1k82c"))

(define rust-console-0.16.3
  (crate-source "console" "0.16.3"
                "11zwz1vnfr0nx6dyjx0gjymp8864y5hxwf01ynfd2s8kapsqlknn"))

(define rust-console-0.16.8
  (crate-source "console" "0.16.8"
                "1wvj9ygdxj16127b3hd59h9xnvlxlz2lznczj6z62l0cwx6hlxfx"))

(define rust-console-api-0.9.0
  (crate-source "console-api" "0.9.0"
                "1lr09fzbaq8gf8wmlbd5k3v3y5h1d7zhs78cj462yzk6nr4rfng8"))

(define rust-console-subscriber-0.5.0
  (crate-source "console-subscriber" "0.5.0"
                "14kmygqvdrks4jmr8ln6wwlgfi199h8q1hxnl5bh95nxv2viajgv"))

(define rust-const-oid-0.10.2
  (crate-source "const-oid" "0.10.2"
                "0p7m286mp8aai4sa72g7ji6qm0d4ns8wg4i4b2hj9p9615zm3vx6"))

(define rust-const-oid-0.10.3
  (crate-source "const-oid" "0.10.3"
                "16is3l224m0m7lc2zqhmnfhv8mljkv1274v8k6hj32imhjld95dy"))

(define rust-const-oid-0.9.6
  (crate-source "const-oid" "0.9.6"
                "1y0jnqaq7p2wvspnx7qj76m7hjcqpz73qzvr9l2p9n2s51vr6if2"))

(define rust-const-panic-0.2.15
  (crate-source "const_panic" "0.2.15"
                "0lp6i96dnbpal6k6zdmlpmwa2zgbrpwnjff46jpf7514qjmcsqp2"))

(define rust-const-panic-0.2.17
  (crate-source "const_panic" "0.2.17"
                "18yaswwm286qndxr174y4m3gwv5k3h9352bg94y1ds7c52azf0wn"))

(define rust-const-random-0.1.20
  (crate-source "const-random" "0.1.20"
                "0b4mdv2n8nmp4agyjxhhw1cmw4xhf50si38d6g86ywcwwyrlp3fk"))

(define rust-const-random-macro-0.1.18
  (crate-source "const-random-macro" "0.1.18"
                "0mw4zaw3b7bddg4fnifn83am39w0d24dymwxxlzwnj7wx68v8syn"))

(define rust-conv-0.3.3
  (crate-source "conv" "0.3.3"
                "168j1npqrif1yqxbgbk0pdrx9shzhs5ylc5a4xw49b6hbxi11zvq"))

(define rust-convert-case-0.10.0
  (crate-source "convert_case" "0.10.0"
                "1fff1x78mp2c233g68my0ag0zrmjdbym8bfyahjbfy4cxza5hd33"))

(define rust-cookie-factory-0.3.3
  (crate-source "cookie-factory" "0.3.3"
                "18mka6fk3843qq3jw1fdfvzyv05kx7kcmirfbs2vg2kbw9qzm1cq"))

(define rust-core-detect-1.0.0
  (crate-source "core_detect" "1.0.0"
                "0j0xp1j6f9lrp4ybylc3d0zdg8jq2hkmr1122qyil14qk84q13vz"))

(define rust-core-foundation-0.10.1
  (crate-source "core-foundation" "0.10.1"
                "1xjns6dqf36rni2x9f47b65grxwdm20kwdg9lhmzdrrkwadcv9mj"))

(define rust-core-foundation-0.9.4
  (crate-source "core-foundation" "0.9.4"
                "13zvbbj07yk3b61b8fhwfzhy35535a583irf23vlcg59j7h9bqci"))

(define rust-core-foundation-sys-0.8.7
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "core-foundation-sys" "0.8.7"
                "12w8j73lazxmr1z0h98hf3z623kl8ms7g07jch7n4p8f9nwlhdkp"))

(define rust-core-graphics-0.23.2
  (crate-source "core-graphics" "0.23.2"
                "10dhv3gk4kmbzl14xxkrhhky4fdp8h6nzff6h0019qgr6nz84xy0"))

(define rust-core-graphics-types-0.1.3
  (crate-source "core-graphics-types" "0.1.3"
                "1bxg8nxc8fk4kxnqyanhf36wq0zrjr552c58qy6733zn2ihhwfa5"))

(define rust-cpubits-0.1.1
  (crate-source "cpubits" "0.1.1"
                "1bh6rvanxm00myf1rmnh44hq2jdxn69971c92s4klz0k76f5zf0m"))

(define rust-cpufeatures-0.2.17
  (crate-source "cpufeatures" "0.2.17"
                "10023dnnaghhdl70xcds12fsx2b966sxbxjq5sxs49mvxqw5ivar"))

(define rust-cpufeatures-0.3.0
  (crate-source "cpufeatures" "0.3.0"
                "00fjhygsqmh4kbxxlb99mcsbspxcai6hjydv4c46pwb67wwl2alb"))

(define rust-cpufeatures-0.3.2
  (crate-source "cpufeatures" "0.3.2"
                "0kxsm8x6qca563r04815yb4j49afvj7zh6k7ypzixagw7gspaa3r"))

(define rust-crabtime-1.1.4
  (crate-source "crabtime" "1.1.4"
                "0y43p67vqi8sarzqkyqk2v9zdwhp3l4qyh5w70wgnm6lmq8mwq41"))

(define rust-crabtime-internal-1.1.4
  (crate-source "crabtime-internal" "1.1.4"
                "034hhng8fmbc6hnrmn6ilrz95x3rvrfgvhaz0in05ffzwr1zp6z4"))

(define rust-crc-3.4.0
  (crate-source "crc" "3.4.0"
                "03dsq5qsv86m35ikg84l80d00wnkjm8q4pjxgac0vaqjrnhs5f2y"))

(define rust-crc-catalog-2.5.0
  (crate-source "crc-catalog" "2.5.0"
                "0lq8dl60g457za8la86pak6i7ydxanm2lrpkqh5kyjkbz7m9hxi1"))

(define rust-crc32fast-1.5.0
  (crate-source "crc32fast" "1.5.0"
                "04d51liy8rbssra92p0qnwjw8i9rm9c4m3bwy19wjamz1k4w30cl"))

(define rust-crc32fast-1.5.6
  (crate-source "crc32fast" "1.5.6"
                "0ib9brzcw1m9i48941zxx1figfq662qzzd1qcfrb0wgangyfi6px"))

(define rust-criterion-0.8.2
  (crate-source "criterion" "0.8.2"
                "1wwq9pfildrkqgb5pq3mwmv297kvvsizkx7m6sjzk4i4mar4c04m"))

(define rust-criterion-plot-0.8.2
  (crate-source "criterion-plot" "0.8.2"
                "1si9mrnzgs0123mr6d5pmhxq29rxph2q6pbvwjal6mav9wphmn6q"))

(define rust-crossbeam-channel-0.5.15
  (crate-source "crossbeam-channel" "0.5.15"
                "1cicd9ins0fkpfgvz9vhz3m9rpkh6n8d3437c3wnfsdkd3wgif42"))

(define rust-crossbeam-deque-0.8.6
  (crate-source "crossbeam-deque" "0.8.6"
                "0l9f1saqp1gn5qy0rxvkmz4m6n7fc0b3dbm6q1r5pmgpnyvi3lcx"))

(define rust-crossbeam-deque-0.8.7
  (crate-source "crossbeam-deque" "0.8.7"
                "1sqcxia1mmz2fw8ba1v72jjrvbkvg7c6sz9l3sl07sv1gggf10ai"))

(define rust-crossbeam-deque-0.8.8
  (crate-source "crossbeam-deque" "0.8.8"
                "06kip6ay8wcx5y4flg6wxbnyd44ay8308c8lf8y3iglh6v3kybv2"))

(define rust-crossbeam-epoch-0.9.18
  (crate-source "crossbeam-epoch" "0.9.18"
                "03j2np8llwf376m3fxqx859mgp9f83hj1w34153c7a9c7i5ar0jv"))

(define rust-crossbeam-epoch-0.9.20
  (crate-source "crossbeam-epoch" "0.9.20"
                "0gzg0v8in20iajikalg5i5qgpp0m26r426f0fs8nwk953w218s9d"))

(define rust-crossbeam-epoch-0.9.21
  (crate-source "crossbeam-epoch" "0.9.21"
                "17bdp2linl0milbmx00s3bda3fphgc85im1gqwa3p6hhhw39hx6w"))

(define rust-crossbeam-queue-0.3.14
  (crate-source "crossbeam-queue" "0.3.14"
                "1bizbcv98anbink3gr3xhnb757d9vj6pcv7df2f4hybl5xvbvs03"))

(define rust-crossbeam-utils-0.8.21
  (crate-source "crossbeam-utils" "0.8.21"
                "0a3aa2bmc8q35fb67432w16wvi54sfmb69rk9h5bhd18vw0c99fh"))

(define rust-crossbeam-utils-0.8.22
  (crate-source "crossbeam-utils" "0.8.22"
                "05vwf7pmjq8c8f3fp5qqdm0z3cnk4p62wi8spf0jms5yjnh3v031"))

(define rust-crossbeam-utils-0.8.23
  (crate-source "crossbeam-utils" "0.8.23"
                "1ilan2nw7fvka8hki80fr57a5dgd4mvcsvwq60437j6yvlwyw7m3"))

(define rust-crunchy-0.2.4
  (crate-source "crunchy" "0.2.4"
                "1mbp5navim2qr3x48lyvadqblcxc1dm0lqr0swrkkwy2qblvw3s6"))

(define rust-cryfs-blobstore-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-blobstore" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-blockstore-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-blockstore" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-cli-utils-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-cli-utils" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-concurrent-store-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-concurrent-store"
                              "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-config-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-config" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-crypto-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-crypto" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-filesystem-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-filesystem" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-fsblobstore-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-fsblobstore" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-rustfs-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-rustfs" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-utils-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-utils" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-cryfs-version-2.0.0-alpha3.e2da97b
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/cryfs/cryfs")
          (commit "e2da97b1d6e33eefeec7f52bc8859c3ddc60e85d")))
    (file-name (git-file-name "rust-cryfs-version" "2.0.0-alpha3.e2da97b"))
    (sha256 (base32 "06v0xw0xsa8k6f68xrm5fmqx17addsm4gynr85r2v9rxwahfp77h"))))

(define rust-crypto-bigint-0.5.5
  (crate-source "crypto-bigint" "0.5.5"
                "0xmbdff3g6ii5sbxjxc31xfkv9lrmyril4arh3dzckd4gjsjzj8d"))

(define rust-crypto-common-0.1.6
  (crate-source "crypto-common" "0.1.6"
                "1cvby95a6xg7kxdz5ln3rl9xh66nz66w46mm3g56ri1z5x815yqv"))

(define rust-crypto-common-0.1.7
  (crate-source "crypto-common" "0.1.7"
                "02nn2rhfy7kvdkdjl457q2z0mklcvj9h662xrq6dzhfialh2kj3q"))

(define rust-crypto-common-0.2.2
  (crate-source "crypto-common" "0.2.2"
                "0lql5wjlrjkd3r0w32rwbgqfmgg84ms3h65ldnlckmkc3nb4qvnf"))

(define rust-ctr-0.9.2
  (crate-source "ctr" "0.9.2"
                "0d88b73waamgpfjdml78icxz45d95q7vi2aqa604b0visqdfws83"))

(define rust-ctutils-0.4.2
  (crate-source "ctutils" "0.4.2"
                "17m2s9jv7i780k26cq2fcyslg0pakv9plwdrmygdwha1hfiiambx"))

(define rust-ctutils-0.4.9
  (crate-source "ctutils" "0.4.9"
                "04xfqc5hnmb62piddsfzaanxzak4dqi4k6ng3av841pyis5k1ra6"))

(define rust-cursor-icon-1.2.0
  (crate-source "cursor-icon" "1.2.0"
                "0bvkw7ak1mqwcpkgd9lh7n00hcvlh87jfl7188f231nz6zfy2ypj"))

(define rust-curve25519-dalek-4.1.3
  (crate-source "curve25519-dalek" "4.1.3"
                "1gmjb9dsknrr8lypmhkyjd67p1arb8mbfamlwxm7vph38my8pywp"))

(define rust-curve25519-dalek-derive-0.1.1
  (crate-source "curve25519-dalek-derive" "0.1.1"
                "1cry71xxrr0mcy5my3fb502cwfxy6822k4pm19cwrilrg7hq4s7l"))

(define rust-custom-derive-0.1.7
  (crate-source "custom_derive" "0.1.7"
                "1f81bavw1wnykwh21hh4yyzigs6zl6f6pkk9p3car8kq95yfb2pg"))

(define rust-daemonizable-0.2.0
  (crate-source "daemonizable" "0.2.0"
                "1g2y520nidfy6k09fyh46xn4dkn95d5444i8kqvzwcfr7gs5va81"))

(define rust-daemonizable-macros-0.2.0
  (crate-source "daemonizable-macros" "0.2.0"
                "1z1phh3ansf92788p9ksymyck204c56mj8gr6pcz6n6mdbx0dski"))

(define rust-darling-0.20.11
  (crate-source "darling" "0.20.11"
                "1vmlphlrlw4f50z16p4bc9p5qwdni1ba95qmxfrrmzs6dh8lczzw"))

(define rust-darling-0.23.0
  (crate-source "darling" "0.23.0"
                "179fj6p6ajw4dnkrik51wjhifxwy02x5zhligyymcb905zd17bi5"))

(define rust-darling-0.24.1
  (crate-source "darling" "0.24.1"
                "1v625grpyqddgaslgc0kzha41vzqy91yyg80ra9vjc363f8ga5zd"))

(define rust-darling-core-0.20.11
  (crate-source "darling_core" "0.20.11"
                "0bj1af6xl4ablnqbgn827m43b8fiicgv180749f5cphqdmcvj00d"))

(define rust-darling-core-0.23.0
  (crate-source "darling_core" "0.23.0"
                "1c033vrks38vpw8kwgd5w088dsr511kfz55n9db56prkgh7sarcq"))

(define rust-darling-core-0.24.1
  (crate-source "darling_core" "0.24.1"
                "1zyxlb9ypzb3pzm0l8jy09x2kvd7x7qd50b1z0caxal5fk7y4dv8"))

(define rust-darling-macro-0.20.11
  (crate-source "darling_macro" "0.20.11"
                "1bbfbc2px6sj1pqqq97bgqn6c8xdnb2fmz66f7f40nrqrcybjd7w"))

(define rust-darling-macro-0.23.0
  (crate-source "darling_macro" "0.23.0"
                "13fvzji9xyp304mgq720z5l0xgm54qj68jibwscagkynggn88fdc"))

(define rust-darling-macro-0.24.1
  (crate-source "darling_macro" "0.24.1"
                "1197l1qqsxssys3nnz58x36nv5kzpbjipsxv6dw2yazh7rf17ira"))

(define rust-data-encoding-2.11.1
  (crate-source "data-encoding" "2.11.1"
                "01hzn6jwv19320gvk85vvvay5ljhx12srvicz292fvpl3mas90s5"))

(define rust-der-0.7.10
  (crate-source "der" "0.7.10"
                "1jyxacyxdx6mxbkfw99jz59dzvcd9k17rq01a7xvn1dr6wl87hg7"))

(define rust-der-parser-10.0.0
  (crate-source "der-parser" "10.0.0"
                "19n13gjidjcbj23ps6fww322zx8mz4kfs4cvsd6kqnjx84b51nh7"))

(define rust-deranged-0.5.8
  (crate-source "deranged" "0.5.8"
                "0711df3w16vx80k55ivkwzwswziinj4dz05xci3rvmn15g615n3w"))

(define rust-deranged-0.5.9
  (crate-source "deranged" "0.5.9"
                "13nj445c8frp617vx84g1m5yp1gg63sg09gscbf907xdw8nfg7cy"))

(define rust-derivative-2.2.0
  (crate-source "derivative" "2.2.0"
                "02vpb81wisk2zh1d5f44szzxamzinqgq2k8ydrfjj2wwkrgdvhzw"))

(define rust-derive-more-2.1.1
  (crate-source "derive_more" "2.1.1"
                "0d5i10l4aff744jw7v4n8g6cv15rjk5mp0f1z522pc2nj7jfjlfp"))

(define rust-derive-more-impl-2.1.1
  (crate-source "derive_more-impl" "2.1.1"
                "1jwdp836vymp35d7mfvvalplkdgk2683nv3zjlx65n1194k9g6kr"))

(define rust-derive-where-1.7.0
  (crate-source "derive-where" "1.7.0"
                "0rxmyjmci9lf871hxifjrf54x2zdcs5dxj57rn63fxl59s2r8arf"))

(define rust-dialoguer-0.12.0
  (crate-source "dialoguer" "0.12.0"
                "15mdq2cp838yiq9fs1jkhvskixvlqz5p8f8dipkn88xz06sh9w95"))

(define rust-diff-0.1.13
  (crate-source "diff" "0.1.13"
                "1j0nzjxci2zqx63hdcihkp0a4dkdmzxd7my4m7zk6cjyfy34j9an"))

(define rust-difflib-0.4.0
  (crate-source "difflib" "0.4.0"
                "1s7byq4d7jgf2hcp2lcqxi2piqwl8xqlharfbi8kf90n8csy7131"))

(define rust-digest-0.10.7
  (crate-source "digest" "0.10.7"
                "14p2n6ih29x81akj097lvz7wi9b6b9hvls0lwrv7b6xwyy0s5ncy"))

(define rust-digest-0.11.3
  (crate-source "digest" "0.11.3"
                "1hnmhd4rkybr11292w42pz9ppzx1h49glrhqg107k4s1b2xnvpgi"))

(define rust-dirs-4.0.0
  (crate-source "dirs" "4.0.0"
                "0n8020zl4f0frfnzvgb9agvk4a14i1kjz4daqnxkgslndwmaffna"))

(define rust-dirs-6.0.0
  (crate-source "dirs" "6.0.0"
                "0knfikii29761g22pwfrb8d0nqpbgw77sni9h2224haisyaams63"))

(define rust-dirs-sys-0.3.7
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "dirs-sys" "0.3.7"
                "19md1cnkazham8a6kh22v12d8hh3raqahfk6yb043vrjr68is78v"))

(define rust-dirs-sys-0.5.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "dirs-sys" "0.5.0"
                "1aqzpgq6ampza6v012gm2dppx9k35cdycbj54808ksbys9k366p0"))

(define rust-dispatch-0.2.0
  (crate-source "dispatch" "0.2.0"
                "0fwjr9b7582ic5689zxj8lf7zl94iklhlns3yivrnv8c9fxr635x"))

(define rust-dispatch2-0.3.1
  (crate-source "dispatch2" "0.3.1"
                "0f5xmnbzpaz1g80m27kd804p75nswh0ikb6wvqh4ba3x9rz3c3hy"))

(define rust-displaydoc-0.2.6
  (crate-source "displaydoc" "0.2.6"
                "0kyxwfbdmagd8afzb2pzja7wj8dhah7smxdsgw00iq8pa2jhmiqs"))

(define rust-displaydoc-0.2.7
  (crate-source "displaydoc" "0.2.7"
                "1a42mwpgpwcqq2qqgkcc630wvsc2p2dkmgacjnclginwfz9js8y6"))

(define rust-divrem-1.0.0
  (crate-source "divrem" "1.0.0"
                "10nx8ipssl505knk1g42hb0w1r367nq2j2aysv0i4ppgiwgfbpb9"))

(define rust-dlib-0.5.3
  (crate-source "dlib" "0.5.3"
                "0jpr4smrwrv8xj70mz4ixnbc6ljm82f12z2mz1hv89056y3wv3mb"))

(define rust-doc-comment-0.3.4
  (crate-source "doc-comment" "0.3.4"
                "1j8jbrw8335hciwn3h2idkfc3kmx3pfn0sxcwjw1m8lmn6w5a2bq"))

(define rust-document-features-0.2.12
  (crate-source "document-features" "0.2.12"
                "0qcgpialq3zgvjmsvar9n6v10rfbv6mk6ajl46dd4pj5hn3aif6l"))

(define rust-dotenvy-0.15.7
  (crate-source "dotenvy" "0.15.7"
                "16s3n973n5aqym02692i1npb079n5mb0fwql42ikmwn8wnrrbbqs"))

(define rust-downcast-0.11.0
  (crate-source "downcast" "0.11.0"
                "1wa78ahlc57wmqyq2ncr80l7plrkgz57xsg7kfzgpcnqac8gld8l"))

(define rust-downcast-rs-1.2.1
  (crate-source "downcast-rs" "1.2.1"
                "1lmrq383d1yszp7mg5i7i56b17x2lnn3kb91jwsq0zykvg2jbcvm"))

(define rust-dpi-0.1.2
  (crate-source "dpi" "0.1.2"
                "0xhsvzgjvdch2fwmfc9vkb708b0q59b6imypyjlgbiigyb74rcfq"))

(define rust-dtor-1.0.5
  (crate-source "dtor" "1.0.5"
                "0jyqvwhyf725fh64j1anq1yylpynj3l6vmc3r5bspvb4m91qwwvd"))

(define rust-dunce-1.0.5
  (crate-source "dunce" "1.0.5"
                "04y8wwv3vvcqaqmqzssi6k0ii9gs6fpz96j5w9nky2ccsl23axwj"))

(define rust-duplicate-2.0.1
  (crate-source "duplicate" "2.0.1"
                "091cfk8krd3k31pc50qaz2h1xnsi3nhzmazdrbxbyv0p945g34lf"))

(define rust-dyn-clone-1.0.20
  (crate-source "dyn-clone" "1.0.20"
                "0m956cxcg8v2n8kmz6xs5zl13k2fak3zkapzfzzp7pxih6hix26h"))

(define rust-ecdsa-0.16.9
  (crate-source "ecdsa" "0.16.9"
                "1jhb0bcbkaz4001sdmfyv8ajrv8a1cg7z7aa5myrd4jjbhmz69zf"))

(define rust-ecolor-0.38.1
  (crate-source "ecolor" "0.38.1"
                "19axwxkdkc7g3vfk9yal34vgigjzjviqc3hpq2fry3x9dsqdf35d"))

(define rust-ed25519-1.5.3
  (crate-source "ed25519" "1.5.3"
                "1rzydm5wd8szkddx3g55w4vm86y1ika8qp8qwckada5vf1fg7kwi"))

(define rust-ed25519-2.2.3
  (crate-source "ed25519" "2.2.3"
                "0lydzdf26zbn82g7xfczcac9d7mzm3qgx934ijjrd5hjpjx32m8i"))

(define rust-ed25519-dalek-2.2.0
  (crate-source "ed25519-dalek" "2.2.0"
                "1agcwij1z687hg26ngzwhnmpz29b2w56m8z1ap3pvrnfh709drvh"))

(define rust-eframe-0.38.1
  (crate-source "eframe" "0.38.1"
                "1zh3byqv21062aq20dc2d18f7jzh0p0m8ak4qi99fzadmx77c958"))

(define rust-egui-0.38.1
  (crate-source "egui" "0.38.1"
                "09nvhmraxy61wvkjv833iafvzs5wj2vgxb3vhfrxirs0a93bkva5"))

(define rust-egui-glow-0.38.1
  (crate-source "egui_glow" "0.38.1"
                "1rs5l87yvhb8bp6xwnw36q5jz39ydqkn1vdmsn6nlg4z0krja2ra"))

(define rust-egui-wgpu-0.38.1
  (crate-source "egui-wgpu" "0.38.1"
                "13h8ci624qrbqihxrlhyn2irzmb1d1bfsfha2grqbva68l5ncbp8"))

(define rust-egui-winit-0.38.1
  (crate-source "egui-winit" "0.38.1"
                "144kppjp3lzc1vdfjv2bxydpb0pbxbwpa4iy4kj0b9hzxcj1llm9"))

(define rust-either-1.16.0
  (crate-source "either" "1.16.0"
                "17k7jfbdz7k440h6lws9baz8p9zlxgb41sig3w81h80nwzsjyqli"))

(define rust-either-1.17.0
  (crate-source "either" "1.17.0"
                "07dagpwcfdzpkb1n7fxkx0q3nv80rnf81v7gwlz9ljx22mn8yply"))

(define rust-either-1.19.0
  (crate-source "either" "1.19.0"
                "1gjq21g0sgk5ylpj85zafcinwhh3jj91i6drhb4278vw2v17370f"))

(define rust-elliptic-curve-0.13.8
  (crate-source "elliptic-curve" "0.13.8"
                "0ixx4brgnzi61z29r3g1606nh2za88hzyz8c5r3p6ydzhqq09rmm"))

(define rust-emath-0.38.1
  (crate-source "emath" "0.38.1"
                "0x9c1vrrp679wfhiaa3a0jc2p68m748licp1arcjs3r1cy19lll1"))

(define rust-embed-doc-image-0.1.4
  (crate-source "embed-doc-image" "0.1.4"
                "0vhn8wnbkm61ranfhpmzrs7mbyjqarcrcs6b4lj857bd4f8zadmg"))

(define rust-embedded-io-0.4.0
  (crate-source "embedded-io" "0.4.0"
                "1v9wrc5nsgaaady7i3ya394sik5251j0iq5rls7mrx7fv696h6pg"))

(define rust-embedded-io-0.6.1
  (crate-source "embedded-io" "0.6.1"
                "0v901xykajh3zffn6x4cnn4fhgfw3c8qpjwbsk6gai3gaccg3l7d"))

(define rust-encode-unicode-1.0.0
  (crate-source "encode_unicode" "1.0.0"
                "1h5j7j7byi289by63s3w4a8b3g6l5ccdrws7a67nn07vdxj77ail"))

(define rust-encoding-rs-0.8.35
  (crate-source "encoding_rs" "0.8.35"
                "1wv64xdrr9v37rqqdjsyb8l8wzlcbab80ryxhrszvnj59wy0y0vm"))

(define rust-encoding-rs-0.8.44
  (crate-source "encoding_rs" "0.8.44"
                "1xb9w64hibnyh68sfh9qll8h43k3716j5nzr0jdqdaq4wxsk29c9"))

(define rust-endi-1.1.1
  (crate-source "endi" "1.1.1"
                "16a0076dx41vgrzzimm9clcym77h732czqjiajanmzvd1i1y5dv6"))

(define rust-enumflags2-0.7.12
  (crate-source "enumflags2" "0.7.12"
                "1vzcskg4dca2jiflsfx1p9yw1fvgzcakcs7cpip0agl51ilgf9qh"))

(define rust-enumflags2-derive-0.7.12
  (crate-source "enumflags2_derive" "0.7.12"
                "09rqffacafl1b83ir55hrah9gza0x7pzjn6lr6jm76fzix6qmiv7"))

(define rust-env-filter-1.0.1
  (crate-source "env_filter" "1.0.1"
                "1vvf9xhaxm0m78bp23b8j3cbv1vm5vffn3gaas27mc64rhm0rs9j"))

(define rust-env-logger-0.10.2
  (crate-source "env_logger" "0.10.2"
                "1005v71kay9kbz1d5907l0y7vh9qn2fqsp2yfgb8bjvin6m0bm2c"))

(define rust-env-logger-0.11.10
  (crate-source "env_logger" "0.11.10"
                "0smmk1hqzk7z91rg7fdq98d03gh9kidkd0ymim43zb4n457w0886"))

(define rust-envtestkit-1.1.2
  (crate-source "envtestkit" "1.1.2"
                "0bsl27xrpb22259qhk28rpqybqhsagsqzpw3m1v0wnwsx534b8af"))

(define rust-epaint-0.38.1
  (crate-source "epaint" "0.38.1"
                "1fl0fcz2qdhv3brrgqani1dgjryh8lpnr3qw20hs2r5zb5h8jg3y"))

(define rust-epaint-default-fonts-0.38.1
  (crate-source "epaint_default_fonts" "0.38.1"
                "1r5gzpkh9f9dx1hm2311qxxcza71jxrhw7lz5br0qz98yjynl2nf"))

(define rust-equator-0.4.2
  (crate-source "equator" "0.4.2"
                "1z760z5r0haxjyakbqxvswrz9mq7c29arrivgq8y1zldhc9v44a7"))

(define rust-equator-macro-0.4.2
  (crate-source "equator-macro" "0.4.2"
                "1cqzx3cqn9rxln3a607xr54wippzff56zs5chqdf3z2bnks3rwj4"))

(define rust-equivalent-1.0.2
  (crate-source "equivalent" "1.0.2"
                "03swzqznragy8n0x31lqc78g2af054jwivp7lkrbrc0khz74lyl7"))

(define rust-equivalent-1.0.3
  (crate-source "equivalent" "1.0.3"
                "09nqddaa84mix3vil6r02jlmya3qypi4j45dhzb8yphf83ap9l80"))

(define rust-errno-0.3.14
  (crate-source "errno" "0.3.14"
                "1szgccmh8vgryqyadg8xd58mnwwicf39zmin3bsn63df2wbbgjir"))

(define rust-errno-0.3.15
  (crate-source "errno" "0.3.15"
                "0xj7g0gdrgylxchyzxpfvvb5322j87zbhgal3pjr1fyfyiw6wpg3"))

(define rust-error-code-3.4.0
  (crate-source "error-code" "3.4.0"
                "1dv1fs1h1zkgvpvck23cgw61jji3rysdm26579j5ldm8sjpl6lqb"))

(define rust-erydanos-0.2.18
  (crate-source "erydanos" "0.2.18"
                "1cczx18693ymk7blhfgvrd63lssracnkqfa593kfrsfqgscc9gcc"))

(define rust-etcetera-0.11.0
  (crate-source "etcetera" "0.11.0"
                "15myc4rl62iah8acdl1sxmrdxb8ci55zbphrv07s55qx3i6wqj6y"))

(define rust-euclid-0.22.14
  (crate-source "euclid" "0.22.14"
                "01ksjl4vb8ms89laswnjpld3z4n6c1s7qlqq0djx3imiwdjm787i"))

(define rust-event-listener-2.5.3
  (crate-source "event-listener" "2.5.3"
                "1q4w3pndc518crld6zsqvvpy9lkzwahp2zgza9kbzmmqh9gif1h2"))

(define rust-event-listener-5.4.1
  (crate-source "event-listener" "5.4.1"
                "1asnp3agbr8shcl001yd935m167ammyi8hnvl0q1ycajryn6cfz1"))

(define rust-event-listener-5.4.2
  (crate-source "event-listener" "5.4.2"
                "1lk9sv7r07l58jk263s18896l55mx9jv0g1rm4hj2mpi3paas8ss"))

(define rust-event-listener-strategy-0.5.4
  (crate-source "event-listener-strategy" "0.5.4"
                "14rv18av8s7n8yixg38bxp5vg2qs394rl1w052by5npzmbgz7scb"))

(define rust-exr-1.74.2
  (crate-source "exr" "1.74.2"
                "1wxd45pcgcc1zs7dcl39i2c4plp1w2gkzfizxq0mwab4k4nf87vi"))

(define rust-fallible-iterator-0.3.0
  (crate-source "fallible-iterator" "0.3.0"
                "0ja6l56yka5vn4y4pk6hn88z0bpny7a8k1919aqjzp0j1yhy9k1a"))

(define rust-fallible-streaming-iterator-0.1.9
  (crate-source "fallible-streaming-iterator" "0.1.9"
                "0nj6j26p71bjy8h42x6jahx1hn0ng6mc2miwpgwnp8vnwqf4jq3k"))

(define rust-fastrand-2.4.1
  (crate-source "fastrand" "2.4.1"
                "1mnqxxnxvd69ma9mczabpbbsgwlhd6l78yv3vd681453a9s247wz"))

(define rust-fastrand-2.5.0
  (crate-source "fastrand" "2.5.0"
                "08q2r30y62winysimnlpbvw9kiwn0rmdlidqlmzd6z90mv764z6s"))

(define rust-fax-0.2.7
  (crate-source "fax" "0.2.7"
                "0nmc65jjdym0f7lr4qm2q7awz1p5arm8i19wv1cmsg92cfahgwfa"))

(define rust-fdeflate-0.3.7
  (crate-source "fdeflate" "0.3.7"
                "130ga18vyxbb5idbgi07njymdaavvk6j08yh1dfarm294ssm6s0y"))

(define rust-fearless-simd-1.3.0
  (crate-source "fearless_simd" "1.3.0"
                "16g5k4gm2inql5kprw8qmph8nd04zvdz7594x7zs9scbd98hfwba"))

(define rust-fearless-simd-macros-0.1.0
  (crate-source "fearless_simd_macros" "0.1.0"
                "059k6mlg9k15vr0b7a1kff836fsqsq7yczidg20hnfc5d16dk49y"))

(define rust-fern-0.7.1
  (crate-source "fern" "0.7.1"
                "0a9v59vcq2fgd6bwgbfl7q6b0zzgxn85y6g384z728wvf1gih5j3"))

(define rust-ff-0.13.1
  (crate-source "ff" "0.13.1"
                "14v3bc6q24gbcjnxjfbq2dddgf4as2z2gd4mj35gjlrncpxhpdf0"))

(define rust-fiat-crypto-0.2.9
  (crate-source "fiat-crypto" "0.2.9"
                "07c1vknddv3ak7w89n85ik0g34nzzpms6yb845vrjnv9m4csbpi8"))

(define rust-field-offset-0.3.6
  (crate-source "field-offset" "0.3.6"
                "0zq5sssaa2ckmcmxxbly8qgz3sxpb8g1lwv90sdh1z74qif2gqiq"))

(define rust-find-msvc-tools-0.1.10
  (crate-source "find-msvc-tools" "0.1.10"
                "1pp1612g5k6im9732g16j6a87czhb35xcyzlrpq2mkgdwrrkbdr6"))

(define rust-find-msvc-tools-0.1.15
  (crate-source "find-msvc-tools" "0.1.15"
                "0j5sh4lb7g8xh6kd67s0vz037ah5hlp9f2rbgbg9f41rqmf92rhw"))

(define rust-find-msvc-tools-0.1.18
  (crate-source "find-msvc-tools" "0.1.18"
                "1hb0246jmyc8dd4baa85cg7mm9l7fq6xlv320jhsfjcbpjjqbpsb"))

(define rust-find-msvc-tools-0.1.9
  (crate-source "find-msvc-tools" "0.1.9"
                "10nmi0qdskq6l7zwxw5g56xny7hb624iki1c39d907qmfh3vrbjv"))

(define rust-fixedbitset-0.5.9
  (crate-source "fixedbitset" "0.5.9"
                "0xf1ip8a870acgz03jp5h6gfiqrbdlslsgim51wnsf68bisyq1ar"))

(define rust-flate2-1.1.11
  (crate-source "flate2" "1.1.11"
                "1i44w2j9sw5lqvkrw0d0d3dnn84zrz3nzlsyyrq6wr3b68l4jvb2"))

(define rust-flate2-1.1.9
  (crate-source "flate2" "1.1.9"
                "0g2pb7cxnzcbzrj8bw4v6gpqqp21aycmf6d84rzb6j748qkvlgw4"))

(define rust-float-cmp-0.10.0
  (crate-source "float-cmp" "0.10.0"
                "1n760i3nxd2x0zc7fkxkg3vhvdyfbvzngna006cl9s9jacaz775h"))

(define rust-float-cmp-0.8.0
  (crate-source "float-cmp" "0.8.0"
                "1i56hnzjn5pmrcm47fwkmfxiihk7wz5vvcgpb0kpfhzkqi57y9p1"))

(define rust-flume-0.12.0
  (crate-source "flume" "0.12.0"
                "1gnk7gji9r12ig35czj2cq441zf5ijmz0bgnz9gfnxx7dk29n4sy"))

(define rust-fnv-1.0.7
  (crate-source "fnv" "1.0.7"
                "1hc2mcqha06aibcaza94vbi81j6pr9a1bbxrxjfhc91zin8yr7iz"))

(define rust-foldhash-0.1.5
  (crate-source "foldhash" "0.1.5"
                "1wisr1xlc2bj7hk4rgkcjkz3j2x4dhd1h9lwk7mj8p71qpdgbi6r"))

(define rust-foldhash-0.2.0
  (crate-source "foldhash" "0.2.0"
                "1nvgylb099s11xpfm1kn2wcsql080nqmnhj1l25bp3r2b35j9kkp"))

(define rust-font-types-0.12.7
  (crate-source "font-types" "0.12.7"
                "0pgks8skqzhjidjpxkyp154rl335pjf7yf6ydh17jjj6h7byjnl3"))

(define rust-foreign-types-0.3.2
  (crate-source "foreign-types" "0.3.2"
                "1cgk0vyd7r45cj769jym4a6s7vwshvd0z4bqrb92q1fwibmkkwzn"))

(define rust-foreign-types-0.5.0
  (crate-source "foreign-types" "0.5.0"
                "0rfr2zfxnx9rz3292z5nyk8qs2iirznn5ff3rd4vgdwza6mdjdyp"))

(define rust-foreign-types-macros-0.2.4
  (crate-source "foreign-types-macros" "0.2.4"
                "09aj8wl64pqvm6ix1800khgypdhinwinxhfv7n3yn5b95qc90lga"))

(define rust-foreign-types-shared-0.1.1
  (crate-source "foreign-types-shared" "0.1.1"
                "0jxgzd04ra4imjv8jgkmdq59kj8fsz6w4zxsbmlai34h26225c00"))

(define rust-foreign-types-shared-0.3.1
  (crate-source "foreign-types-shared" "0.3.1"
                "0nykdvv41a3d4py61bylmlwjhhvdm0b3bcj9vxhqgxaxnp5ik6ma"))

(define rust-form-urlencoded-1.2.2
  (crate-source "form_urlencoded" "1.2.2"
                "1kqzb2qn608rxl3dws04zahcklpplkd5r1vpabwga5l50d2v4k6b"))

(define rust-form-urlencoded-1.2.3
  (crate-source "form_urlencoded" "1.2.3"
                "0vph40jb1qvkvl52aigslr0hvbg1dhiwdwaxg48i5yxgkqcqk95g"))

(define rust-fragile-2.1.0
  (crate-source "fragile" "2.1.0"
                "1ygw6asivdkyiy7a427hq17bvspr31pzsas1ia0nxf2bl55qcy48"))

(define rust-fs-extra-1.3.0
  (crate-source "fs_extra" "1.3.0"
                "075i25z70j2mz9r7i9p9r521y8xdj81q7skslyb7zhqnnw33fw22"))

(define rust-funty-2.0.0
  (crate-source "funty" "2.0.0"
                "177w048bm0046qlzvp33ag3ghqkqw4ncpzcm5lq36gxf2lla7mg6"))

(define rust-fuse-mt-0.6.4
  (crate-source "fuse_mt" "0.6.4"
                "0hl3vmmvsfmnsk6g56l66gi1sbjbcic9vfc95sm24b1hig6ddmkh"))

(define rust-fuser-0.16.0
  (crate-source "fuser" "0.16.0"
                "0rwkxma5n54fz2f93vncmlzb4pwzi40zwn59g4zgwy92wcx9mchb"))

(define rust-fuser-0.17.0
  (crate-source "fuser" "0.17.0"
                "1kwgd5mfmgqlf4jmi1gwxsgc6zsbjnbxfbz5x4wjw34hg2lfr9c0"))

(define rust-futures-0.3.32
  (crate-source "futures" "0.3.32"
                "0b9q86r5ar18v5xjiyqn7sb8sa32xv98qqnfz779gl7ns7lpw54b"))

(define rust-futures-0.3.33
  (crate-source "futures" "0.3.33"
                "066j5aqz8an05xh4hn5ljdnjn80z3g335v4grx4gaifr57wg3358"))

(define rust-futures-0.3.34
  (crate-source "futures" "0.3.34"
                "18yhwmbdalhz2z9i1vm10hy2v0cfm82dkgcb6vr2msxazfix4ccs"))

(define rust-futures-channel-0.3.32
  (crate-source "futures-channel" "0.3.32"
                "07fcyzrmbmh7fh4ainilf1s7gnwvnk07phdq77jkb9fpa2ffifq7"))

(define rust-futures-channel-0.3.33
  (crate-source "futures-channel" "0.3.33"
                "1bn5hlhfkl1sgypmiachaqcgwmr6wmjal7dyhfyb1zkazvs90996"))

(define rust-futures-channel-0.3.34
  (crate-source "futures-channel" "0.3.34"
                "1i4kwcanpaphn1ax62ci3nx176kglxqx0gnhzqpqdr1rkpbf7ydi"))

(define rust-futures-core-0.3.32
  (crate-source "futures-core" "0.3.32"
                "07bbvwjbm5g2i330nyr1kcvjapkmdqzl4r6mqv75ivvjaa0m0d3y"))

(define rust-futures-core-0.3.33
  (crate-source "futures-core" "0.3.33"
                "1iqdbvcdlplfr2g43h7xrfkv2sg5p1a26x8acz1xgxl07i3hrm9c"))

(define rust-futures-core-0.3.34
  (crate-source "futures-core" "0.3.34"
                "0pjgv4fx0np6hrs5sz5a2phabwv0z70yr51v03injbi44bjrkmlj"))

(define rust-futures-executor-0.3.32
  (crate-source "futures-executor" "0.3.32"
                "17aplz3ns74qn7a04qg7qlgsdx5iwwwkd4jvdfra6hl3h4w9rwms"))

(define rust-futures-executor-0.3.33
  (crate-source "futures-executor" "0.3.33"
                "0n3lpkmcfrsnh40i4armn040gnqbpd257hz5qs46zipjr6f8fm37"))

(define rust-futures-executor-0.3.34
  (crate-source "futures-executor" "0.3.34"
                "0cjl3y7jgg60wwb96ikxj23r6q91ylvx8v675yychv1w3b7lf6q3"))

(define rust-futures-intrusive-0.5.0
  (crate-source "futures-intrusive" "0.5.0"
                "0vwm08d1pli6bdaj0i7xhk3476qlx4pll6i0w03gzdnh7lh0r4qx"))

(define rust-futures-io-0.3.32
  (crate-source "futures-io" "0.3.32"
                "063pf5m6vfmyxj74447x8kx9q8zj6m9daamj4hvf49yrg9fs7jyf"))

(define rust-futures-io-0.3.33
  (crate-source "futures-io" "0.3.33"
                "0yjx13qdm9b2p4w00ddw85k6yccnnmqrlrrz8yfmi5jg7jmfqxs5"))

(define rust-futures-io-0.3.34
  (crate-source "futures-io" "0.3.34"
                "1v9z6wj92ra18kpv0xig21hgpzrvcwmcr8fszyzh64yyay0zmh2k"))

(define rust-futures-lite-2.6.1
  (crate-source "futures-lite" "2.6.1"
                "1ba4dg26sc168vf60b1a23dv1d8rcf3v3ykz2psb7q70kxh113pp"))

(define rust-futures-lite-2.7.0
  (crate-source "futures-lite" "2.7.0"
                "0c0pas5glgs3bmwjdlxfvgjfkzihzyjngd299zfl78k0px2dvai8"))

(define rust-futures-macro-0.3.32
  (crate-source "futures-macro" "0.3.32"
                "0ys4b1lk7s0bsj29pv42bxsaavalch35rprp64s964p40c1bfdg8"))

(define rust-futures-macro-0.3.33
  (crate-source "futures-macro" "0.3.33"
                "02xiyd5y1nk9b805aympj4wq2czgvxnhcml9w9xkc665d3g3qv9d"))

(define rust-futures-macro-0.3.34
  (crate-source "futures-macro" "0.3.34"
                "0i0czvcvsqq4hrccibq2f23004si5z34zjwdxfmqhlrmm15nbfcz"))

(define rust-futures-sink-0.3.32
  (crate-source "futures-sink" "0.3.32"
                "14q8ml7hn5a6gyy9ri236j28kh0svqmrk4gcg0wh26rkazhm95y3"))

(define rust-futures-sink-0.3.33
  (crate-source "futures-sink" "0.3.33"
                "01z38z344hpryw84b6r0rbwcb669d8pyvl2szg10aqwx96n1hi73"))

(define rust-futures-sink-0.3.34
  (crate-source "futures-sink" "0.3.34"
                "07cfvrgc3vxk6sw5g8a8dnrm1mzg6d5mwy08ywa1sgyhyxml4i0r"))

(define rust-futures-task-0.3.32
  (crate-source "futures-task" "0.3.32"
                "14s3vqf8llz3kjza33vn4ixg6kwxp61xrysn716h0cwwsnri2xq3"))

(define rust-futures-task-0.3.33
  (crate-source "futures-task" "0.3.33"
                "02f1y1yvjg1cv998zkgl1706pi9y4fyc9045l1hlmyqyhclfscdj"))

(define rust-futures-task-0.3.34
  (crate-source "futures-task" "0.3.34"
                "1zfilqs8nwlfqz4prk7ihvpp5avvzins87ibzlxzq5fhs7ipshfd"))

(define rust-futures-timer-3.0.4
  (crate-source "futures-timer" "3.0.4"
                "0s39in8ivw7g4d37pf31q02y44zd1hpfkd1pgra2slcqibdzlhxg"))

(define rust-futures-util-0.3.32
  (crate-source "futures-util" "0.3.32"
                "1mn60lw5kh32hz9isinjlpw34zx708fk5q1x0m40n6g6jq9a971q"))

(define rust-futures-util-0.3.33
  (crate-source "futures-util" "0.3.33"
                "1anyg40j5www5l22r2jbn1birsafz4q1w9qmcjk4vqzwasi90ym7"))

(define rust-futures-util-0.3.34
  (crate-source "futures-util" "0.3.34"
                "1g3r9ghzq7c2fh34lis43i72xavk9p84npgfwgb5vfpqcwjajl0d"))

(define rust-fxhash-0.2.1
  (crate-source "fxhash" "0.2.1"
                "037mb9ichariqi45xm6mz0b11pa92gj38ba0409z3iz239sns6y3"))

(define rust-gdk-pixbuf-0.22.0
  (crate-source "gdk-pixbuf" "0.22.0"
                "0imnx7m6f3agw91hqv1zpci658wj71by8k1pvfr43q5ydlvj1x15"))

(define rust-gdk-pixbuf-sys-0.22.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "gdk-pixbuf-sys" "0.22.0"
                "1ywipm5pg65rsyfkb62xb2s013n10kpvg4bb9yslhjzwn4vipws8"))

(define rust-gdk4-0.11.4
  (crate-source "gdk4" "0.11.4"
                "0f8f3zvwq6vwqbnhb0ffzl5zl0wbhvqqva9k0svam8nbdrn2l7nq"))

(define rust-gdk4-sys-0.11.4
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "gdk4-sys" "0.11.4"
                "04wdqzz40653n1i54g5bvp29h587sgsjdl6hqisrj8kxin6n13rx"))

(define rust-generic-array-0.14.7
  (crate-source "generic-array" "0.14.7"
                "16lyyrzrljfq424c3n8kfwkqihlimmsg5nhshbbp48np3yjrqr45"))

(define rust-generic-array-0.14.9
  (crate-source "generic-array" "0.14.9"
                "1wpdn5ngpqkkyyibbg7wa4cfg0y8zjc57spaia2h47jkk0qp9djb"))

(define rust-generic-array-1.4.3
  (crate-source "generic-array" "1.4.3"
                "0lcklxh41rkri8pwjaxmcrq8xjazwkzmbrp2zc7c1sghvhb5zrf2"))

(define rust-generic-array-1.4.5
  (crate-source "generic-array" "1.4.5"
                "0vp3llchb6pri06qv9mk2bxp9hccqyq2rjna90zanwp69s1lcz9k"))

(define rust-generic-tests-0.1.3
  (crate-source "generic-tests" "0.1.3"
                "12d9pb1z4c51mqp4ywxkk5axqj0spxm8a1sy3n8zmxplhijnvzyr"))

(define rust-gethostname-1.1.0
  (crate-source "gethostname" "1.1.0"
                "1n6bj9gh503ggjblfjcai96gmxynxsrykaynljlrfdra34q95m0v"))

(define rust-getopts-0.2.24
  (crate-source "getopts" "0.2.24"
                "1pylvsmq7fillnxmd6g58r7igdrlby412q37ws41z39va2ngpr6g"))

(define rust-getrandom-0.2.17
  (crate-source "getrandom" "0.2.17"
                "1l2ac6jfj9xhpjjgmcx6s1x89bbnw9x6j9258yy6xjkzpq0bqapz"))

(define rust-getrandom-0.3.4
  (crate-source "getrandom" "0.3.4"
                "1zbpvpicry9lrbjmkd4msgj3ihff1q92i334chk7pzf46xffz7c9"))

(define rust-getrandom-0.4.2
  (crate-source "getrandom" "0.4.2"
                "0mb5833hf9pvn9dhvxjgfg5dx0m77g8wavvjdpvpnkp9fil1xr8d"))

(define rust-getrandom-0.4.3
  (crate-source "getrandom" "0.4.3"
                "16b0202fkdwz3p2cyll82dv24ljbn0wiyy829v4lwbkbflyqh3ih"))

(define rust-getrandom-0.4.4
  (crate-source "getrandom" "0.4.4"
                "0gwg306rk0gnssq865nm4svq662rphzk0b8jasbpg2h4vmn3fxaz"))

(define rust-gettext-rs-0.7.7
  (crate-source "gettext-rs" "0.7.7"
                "1prb49j0d33kam9ww0pi5bbr95726ks37s0xjs3fw3vz3gf5fn2x"))

(define rust-gettext-sys-0.26.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "gettext-sys" "0.26.0"
                "1scfknchxmmdfl3w3ik8bnb9rlq3gl3kwaq34gw0zryp1nmmka2f"))

(define rust-ghash-0.5.1
  (crate-source "ghash" "0.5.1"
                "1wbg4vdgzwhkpkclz1g6bs4r5x984w5gnlsj4q5wnafb5hva9n7h"))

(define rust-gif-0.14.2
  (crate-source "gif" "0.14.2"
                "0n81js7vlb9bwrjb765sicza3k0vrihjddrgm2mvpbfr272gr37f"))

(define rust-gimli-0.32.3
  (crate-source "gimli" "0.32.3"
                "1iqk5xznimn5bfa8jy4h7pa1dv3c624hzgd2dkz8mpgkiswvjag6"))

(define rust-gimli-0.34.0
  (crate-source "gimli" "0.34.0"
                "047xmabk4x75a2i47m860d7z9p8bryrbz5jk7di1iia9ngqclcqh"))

(define rust-gio-0.22.8
  (crate-source "gio" "0.22.8"
                "1vcxfs28jrhkvck57x3qgl5ckf4p41s5mpiv86wjdhq9k5k1yglb"))

(define rust-gio-sys-0.22.8
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "gio-sys" "0.22.8"
                "1mdhnh532ridfi6hv8mar34hwf6ywzjf1c84c68xl5ndlxyxqgrm"))

(define rust-git2-0.20.4
  (crate-source "git2" "0.20.4"
                "0azykjpk3j6s354z23jkyq3r3pbmlw9ha1zsxkw5cnnpi1h2b23v"))

(define rust-git2version-0.5.0
  (crate-source "git2version" "0.5.0"
                "0s0840nfhwj8bqrxvjh0jn925qhkqdr8rx7nn4g8i3ggm5wysv9n"))

(define rust-gl-generator-0.14.0
  (crate-source "gl_generator" "0.14.0"
                "0k8j1hmfnff312gy7x1aqjzcm8zxid7ij7dlb8prljib7b1dz58s"))

(define rust-glib-0.22.8
  (crate-source "glib" "0.22.8"
                "0041i04ba9r8sicbvpff7gdg8wr8x2s54khfjqdzr08qplagbg6x"))

(define rust-glib-macros-0.22.6
  (crate-source "glib-macros" "0.22.6"
                "06bgdnz54l50vxkcp8iraab1v1x3v7l5g5s2k0l19iq7jx4j6vah"))

(define rust-glib-sys-0.22.8
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "glib-sys" "0.22.8"
                "0cr2jp2z0g3k9iap56zccbacc9bqxanh8qrchx8nhrwzkx2nf283"))

(define rust-glifo-0.5.0
  (crate-source "glifo" "0.5.0"
                "1ypyc8gn9gh27azf3lv7m35d80a92paf81d4jk4lbk51ksqf7qls"))

(define rust-glob-0.3.3
  (crate-source "glob" "0.3.3"
                "106jpd3syfzjfj2k70mwm0v436qbx96wig98m4q8x071yrq35hhc"))

(define rust-glob-0.3.4
  (crate-source "glob" "0.3.4"
                "02zby4rsidb2ksrnysyrsaap7rk6wpp7vl5chflndafhl5gaisz4"))

(define rust-glow-0.17.0
  (crate-source "glow" "0.17.0"
                "1dddw6wh5lm4apn1w6ikgh92w00n33pgwy6gndmwqr1k90f8w0r9"))

(define rust-glutin-0.32.3
  (crate-source "glutin" "0.32.3"
                "098k0jv7zmndw53rxj54qls5rdxm6yxpgs40zznypkya8pl4s4hj"))

(define rust-glutin-egl-sys-0.7.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "glutin_egl_sys" "0.7.1"
                "1lh2rj77yvdqjx913nrf7xs5h3ialkkldfn3ppz29x4mc6x80ijc"))

(define rust-glutin-glx-sys-0.6.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "glutin_glx_sys" "0.6.1"
                "118ifprw3y4jwrr25x862gh9hwd7fniwpywr4ihqpa25h29v4ywa"))

(define rust-glutin-wgl-sys-0.6.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "glutin_wgl_sys" "0.6.1"
                "0gng2810jb5x133lmy17qifjx6s90lnprm86afg7mfls505y0kic"))

(define rust-glutin-winit-0.5.0
  (crate-source "glutin-winit" "0.5.0"
                "13vqsdsyn9ww7sg3cx05jfgbihwn388vp3yb527p5z7qfmqcmvc5"))

(define rust-gobject-sys-0.22.6
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "gobject-sys" "0.22.6"
                "0b57dwgs2yp56892kp990bxxhmvsr69c2n8k8v7pjyl8kf2n3a12"))

(define rust-graphene-rs-0.22.8
  (crate-source "graphene-rs" "0.22.8"
                "1zvx1l25phywms3y191jd420nwfs4s4kb4mn7bqw6wc9anf6p1gb"))

(define rust-graphene-sys-0.22.8
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "graphene-sys" "0.22.8"
                "017xd7svbz7a8yzhp4zjl63x6dp06cj8l3ayf39p0dcgx3yzszsw"))

(define rust-group-0.13.0
  (crate-source "group" "0.13.0"
                "0qqs2p5vqnv3zvq9mfjkmw3qlvgqb0c3cm6p33srkh7pc9sfzygh"))

(define rust-gsk4-0.11.4
  (crate-source "gsk4" "0.11.4"
                "1zsj97c8kj337by8wgll8f5mznmim7lzdvy0absvip0lbwfbwrxq"))

(define rust-gsk4-sys-0.11.4
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "gsk4-sys" "0.11.4"
                "123hf2kcl44vkll874msafgx090z8cmqgf6g8rk8kvl1wsr7wz2v"))

(define rust-gtk4-0.11.4
  (crate-source "gtk4" "0.11.4"
                "1nbn1dvivwws2x7aw14f1gmpigj6z91ls65qnl3lpxl4ci3a184q"))

(define rust-gtk4-macros-0.11.4
  (crate-source "gtk4-macros" "0.11.4"
                "03nh83f5p3gf4cxv81xrj9lmkia1p1mj094w0gg08sm302a1giss"))

(define rust-gtk4-sys-0.11.4
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "gtk4-sys" "0.11.4"
                "00bg3jmwll7qwdmk30b16ja6bzzmfxml9i158jcb3w3ag1agkf42"))

(define rust-guillotiere-0.7.0
  (crate-source "guillotiere" "0.7.0"
                "1ayh4kjj6wsl6qs6b9ca8i8iqx60938mhymj8z8vldlwk06ff5vb"))

(define rust-h2-0.4.14
  (crate-source "h2" "0.4.14"
                "0cw7jk7kn2vn6f8w8ssh6gis1mljnfjxd606gvi4sjpyjayfy7qp"))

(define rust-h2-0.4.15
  (crate-source "h2" "0.4.15"
                "0mgilh1g8gydcchqi6acs5l6j0gwg5jwpa64sj4b3ncb9v497c3c"))

(define rust-h2-0.4.21
  (crate-source "h2" "0.4.21"
                "1a346ax19kz5x155yi9l940wdlvwf7jwnpp0lvk3y29494n34d5n"))

(define rust-half-2.7.1
  (crate-source "half" "2.7.1"
                "0jyq42xfa6sghc397mx84av7fayd4xfxr4jahsqv90lmjr5xi8kf"))

(define rust-harfrust-0.15.0
  (crate-source "harfrust" "0.15.0"
                "053ir7xhl7c55z478gv1ypfyrj79nmsjvfzdiwyk476m0m0wqpc6"))

(define rust-hashbrown-0.12.3
  (crate-source "hashbrown" "0.12.3"
                "1268ka4750pyg2pbgsr43f0289l5zah4arir2k4igx5a8c6fg7la"))

(define rust-hashbrown-0.15.5
  (crate-source "hashbrown" "0.15.5"
                "189qaczmjxnikm9db748xyhiw04kpmhm9xj9k9hg0sgx7pjwyacj"))

(define rust-hashbrown-0.16.1
  (crate-source "hashbrown" "0.16.1"
                "004i3njw38ji3bzdp9z178ba9x3k0c1pgy8x69pj7yfppv4iq7c4"))

(define rust-hashbrown-0.17.1
  (crate-source "hashbrown" "0.17.1"
                "0jmqz7i4yl6cm7rbn0i2ffkfrmwi6xkmzkaldr2v8bcsx2v0jngd"))

(define rust-hashbrown-0.17.2
  (crate-source "hashbrown" "0.17.2"
                "1g1194xfmdlc8wl098vwg4cqxfh51jwsxyk28glb5zx5lqhslpkk"))

(define rust-hashlink-0.10.0
  (crate-source "hashlink" "0.10.0"
                "1h8lzvnl9qxi3zyagivzz2p1hp6shgddfmccyf6jv7s1cdicz0kk"))

(define rust-hashlink-0.11.1
  (crate-source "hashlink" "0.11.1"
                "0pxkfi2jrcs9a3y05hdnvslpr9h32j0yqjr6db8js0gkqhd00kl2"))

(define rust-hdrhistogram-7.5.4
  (crate-source "hdrhistogram" "7.5.4"
                "07ai0r66l1n53f2757gv07za1l5g1bprb7zz4v75kpbky6c92p3n"))

(define rust-heck-0.4.1
  (crate-source "heck" "0.4.1"
                "1a7mqsnycv5z4z5vnv1k34548jzmc0ajic7c1j8jsaspnhw5ql4m"))

(define rust-heck-0.5.0
  (crate-source "heck" "0.5.0"
                "1sjmpsdl8czyh9ywl3qcsfsq9a307dg4ni2vnlwgnzzqhc4y0113"))

(define rust-hermit-abi-0.5.2
  (crate-source "hermit-abi" "0.5.2"
                "1744vaqkczpwncfy960j2hxrbjl1q01csm84jpd9dajbdr2yy3zw"))

(define rust-hermit-abi-0.5.3
  (crate-source "hermit-abi" "0.5.3"
                "115jzi6ixx2nhkzbr2ijj36634agz32n6ilz2rg7vk5s1vb94xg1"))

(define rust-hex-0.4.3
  (crate-source "hex" "0.4.3"
                "0w1a4davm1lgzpamwnba907aysmlrnygbqmfis2mqjx5m552a93z"))

(define rust-hex-conservative-0.2.2
  (crate-source "hex-conservative" "0.2.2"
                "17qba5mg59b15gld8jz7xywzi6vj8ycipr041k26fqk0mhc6v87x"))

(define rust-hex-conservative-1.2.0
  (crate-source "hex-conservative" "1.2.0"
                "041a52y2pj6nwl12xniihprdbxgiyn564m42qpzz7k31yf2i2hrm"))

(define rust-hkdf-0.13.0
  (crate-source "hkdf" "0.13.0"
                "061halz93gjbshffck2xzrrz9rmkch95rvwn5ipqd2y6433jdaja"))

(define rust-hmac-0.12.1
  (crate-source "hmac" "0.12.1"
                "0pmbr069sfg76z7wsssfk5ddcqd9ncp79fyz6zcm6yn115yc6jbc"))

(define rust-hmac-0.13.0
  (crate-source "hmac" "0.13.0"
                "0gw6avmix6ah63lf70dapxhml4dlcakl9f2lnm6b0hdf6abvq0v3"))

(define rust-hostname-0.4.2
  (crate-source "hostname" "0.4.2"
                "1g8cfg0a1v8y5a0zkncbns8hh24amjgskl39cc583wxfawsslyk1"))

(define rust-hsl-0.1.1
  (crate-source "hsl" "0.1.1"
                "0w69w7g522d5qrjkkany3x361i4aj4afp42yhbnqhfvz2vqvfpsp"))

(define rust-http-1.4.1
  (crate-source "http" "1.4.1"
                "1l7k2ia57z3q7q3ka497krzps795kd3fymm2k12lr623y4nldrwb"))

(define rust-http-1.4.2
  (crate-source "http" "1.4.2"
                "09b4p8fiivkg7wm0b59fyrn1jkm7px298ci7zb9igz6n647gaw39"))

(define rust-http-1.5.0
  (crate-source "http" "1.5.0"
                "1q4wpz5hb4cf37g3jrdyffrpa6ngidmd9wrfph92fddzprl3b3ci"))

(define rust-http-1.6.0
  (crate-source "http" "1.6.0"
                "01bwhmdilbfw6wznrrsikz44yfig4nncicx5za11fbc0hb8c4zd0"))

(define rust-http-body-1.0.1
  (crate-source "http-body" "1.0.1"
                "111ir5k2b9ihz5nr9cz7cwm7fnydca7dx4hc7vr16scfzghxrzhy"))

(define rust-http-body-1.1.0
  (crate-source "http-body" "1.1.0"
                "0b5wj0rdj8p03k20q8x0jy249amg2db919fnmh7zcrgf2clqyana"))

(define rust-http-body-util-0.1.3
  (crate-source "http-body-util" "0.1.3"
                "0jm6jv4gxsnlsi1kzdyffjrj8cfr3zninnxpw73mvkxy4qzdj8dh"))

(define rust-http-body-util-0.1.4
  (crate-source "http-body-util" "0.1.4"
                "1wizkqx9a75x8v5lm7cawpammz8sfvd7cngnkp34wkcfl3b1zx79"))

(define rust-http-body-util-0.1.5
  (crate-source "http-body-util" "0.1.5"
                "07773iilap808wjp6vywlq15zkgwnswqzrv270zxvg2z9biry5i3"))

(define rust-httparse-1.10.1
  (crate-source "httparse" "1.10.1"
                "11ycd554bw2dkgw0q61xsa7a4jn1wb1xbfacmf3dbwsikvkkvgvd"))

(define rust-httpdate-1.0.3
  (crate-source "httpdate" "1.0.3"
                "1aa9rd2sac0zhjqh24c9xvir96g188zldkx0hr6dnnlx5904cfyz"))

(define rust-httpdate-1.0.4
  (crate-source "httpdate" "1.0.4"
                "1cr5q2af1ih51m38vca2bpvm0snzndaj7gg2vddkis1c9dn5rmv2"))

(define rust-human-panic-2.0.8
  (crate-source "human-panic" "2.0.8"
                "0gfcr5s89gl08z5ppiq8ivj25f2h1qyhp5jkjw56wg3p9465v0g2"))

(define rust-humantime-2.3.0
  (crate-source "humantime" "2.3.0"
                "092lpipp32ayz4kyyn4k3vz59j9blng36wprm5by0g2ykqr14nqk"))

(define rust-humantime-2.4.0
  (crate-source "humantime" "2.4.0"
                "059w9i1g0gmfg30axhqh10fvqpym4frsz9iggqlm673h0xkx5k8m"))

(define rust-hybrid-array-0.4.12
  (crate-source "hybrid-array" "0.4.12"
                "1njpm3mmsb6lgr9nn97ld5aavwjzrvijjb4nav0anhnimf1aamci"))

(define rust-hybrid-array-0.4.16
  (crate-source "hybrid-array" "0.4.16"
                "129a0wbr6pj1197zdc7m1j8ndwdk4nisaxn9np4c58mq515vbnmx"))

(define rust-hyper-1.10.1
  (crate-source "hyper" "1.10.1"
                "1624nwrh1ci34psqcl3q8q266kha8kd6fmqjj14qck49l59iqa2m"))

(define rust-hyper-1.11.0
  (crate-source "hyper" "1.11.0"
                "0wha96biivgpj0fpf80a2aar5dfbff1lk62i9x9i2bl53wl5686j"))

(define rust-hyper-1.13.0
  (crate-source "hyper" "1.13.0"
                "1wz8fb81xn3b6slcisrjrp46iixs51qmc07yrfzcdx2db3snz712"))

(define rust-hyper-1.13.1
  (crate-source "hyper" "1.13.1"
                "037b4qjv4j3lqbg7prihc3rilsld4pi9939cf5pq2n9383i06h8b"))

(define rust-hyper-rustls-0.27.11
  (crate-source "hyper-rustls" "0.27.11"
                "1896b3zq2c897w64zyna811sjn3b7lkfkhfgj36vmvxjrvm381cw"))

(define rust-hyper-rustls-0.27.9
  (crate-source "hyper-rustls" "0.27.9"
                "03vfnsm873wsp1dk0q85nxvk7w6syp8c2m5bcdjcyfgg4786ijik"))

(define rust-hyper-timeout-0.5.2
  (crate-source "hyper-timeout" "0.5.2"
                "1c431l5ckr698248yd6bnsmizjy2m1da02cbpmsnmkpvpxkdb41b"))

(define rust-hyper-tls-0.6.0
  (crate-source "hyper-tls" "0.6.0"
                "1q36x2yps6hhvxq5r7mc8ph9zz6xlb573gx0x3yskb0fi736y83h"))

(define rust-hyper-util-0.1.20
  (crate-source "hyper-util" "0.1.20"
                "186zdc58hmm663csmjvrzgkr6jdh93sfmi3q2pxi57gcaqjpqm4n"))

(define rust-hyper-util-0.1.21
  (crate-source "hyper-util" "0.1.21"
                "1zwbrhqr9js6r7db3zd8bsmm6ys1i0abgkc7lyw2d4jgd2b3vh6x"))

(define rust-hyper-util-0.1.22
  (crate-source "hyper-util" "0.1.22"
                "12i6iqv84axyf8hc57wq5gqz72c42jdbw7n3m9lgn04697q69bwl"))

(define rust-iana-time-zone-0.1.65
  (crate-source "iana-time-zone" "0.1.65"
                "0w64khw5p8s4nzwcf36bwnsmqzf61vpwk9ca1920x82bk6nwj6z3"))

(define rust-iana-time-zone-haiku-0.1.2
  (crate-source "iana-time-zone-haiku" "0.1.2"
                "17r6jmj31chn7xs9698r122mapq85mfnv98bb4pg6spm0si2f67k"))

(define rust-icu-collections-2.2.0
  (crate-source "icu_collections" "2.2.0"
                "070r7xd0pynm0hnc1v2jzlbxka6wf50f81wybf9xg0y82v6x3119"))

(define rust-icu-collections-2.4.0
  (crate-source "icu_collections" "2.4.0"
                "1p85w6wf2bfyv1ffbgzln8n440nczv8kw9k3iknhy56kl110l2gy"))

(define rust-icu-locale-core-2.2.0
  (crate-source "icu_locale_core" "2.2.0"
                "0a9cmin5w1x3bg941dlmgszn33qgq428k7qiqn5did72ndi9n8cj"))

(define rust-icu-locale-core-2.4.0
  (crate-source "icu_locale_core" "2.4.0"
                "1h44m6jbiff814wpllybb93010nhlb7l28acvk82hrbwq5brpli5"))

(define rust-icu-normalizer-2.2.0
  (crate-source "icu_normalizer" "2.2.0"
                "1d7krxr0xpc4x9635k1100a24nh0nrc59n65j6yk6gbfkplmwvn5"))

(define rust-icu-normalizer-2.4.0
  (crate-source "icu_normalizer" "2.4.0"
                "16f5hzppvfl136p72ikfdpblljnqjilan8vzzs3mq83g9263njj0"))

(define rust-icu-normalizer-data-2.2.0
  (crate-source "icu_normalizer_data" "2.2.0"
                "0f5d5d5fhhr9937m2z6z38fzh6agf14z24kwlr6lyczafypf0fys"))

(define rust-icu-normalizer-data-2.4.0
  (crate-source "icu_normalizer_data" "2.4.0"
                "1g4cir7jji6wlv98rkmrqv5a3jz9n46f5jd0gyizfhblzf5hiw10"))

(define rust-icu-properties-2.2.0
  (crate-source "icu_properties" "2.2.0"
                "1pkh3s837808cbwxvfagwc28cvwrz2d9h5rl02jwrhm51ryvdqxy"))

(define rust-icu-properties-2.4.0
  (crate-source "icu_properties" "2.4.0"
                "17rpgbrwk5963yaqizl2xq3przhxdi1qdgwqz1y8y5an3jckva1f"))

(define rust-icu-properties-data-2.2.0
  (crate-source "icu_properties_data" "2.2.0"
                "052awny0qwkbcbpd5jg2cd7vl5ry26pq4hz1nfsgf10c3qhbnawf"))

(define rust-icu-properties-data-2.4.0
  (crate-source "icu_properties_data" "2.4.0"
                "1kyzmmgm1jqlfcpqr3nc0wqvnhz7a21khq81wlzicayhhapjk3xr"))

(define rust-icu-provider-2.2.0
  (crate-source "icu_provider" "2.2.0"
                "08dl8pxbwr8zsz4c5vphqb7xw0hykkznwi4rw7bk6pwb3krlr70k"))

(define rust-icu-provider-2.4.0
  (crate-source "icu_provider" "2.4.0"
                "05458rwq7bnw05z1b7dfiyda0wdr56rr0481izp8ii9naqqrjc21"))

(define rust-id-arena-2.3.0
  (crate-source "id-arena" "2.3.0"
                "0m6rs0jcaj4mg33gkv98d71w3hridghp5c4yr928hplpkgbnfc1x"))

(define rust-ident-case-1.0.1
  (crate-source "ident_case" "1.0.1"
                "0fac21q6pwns8gh1hz3nbq15j8fi441ncl6w4vlnd1cmc55kiq5r"))

(define rust-idna-1.1.0
  (crate-source "idna" "1.1.0"
                "1pp4n7hppm480zcx411dsv9wfibai00wbpgnjj4qj0xa7kr7a21v"))

(define rust-idna-adapter-1.2.2
  (crate-source "idna_adapter" "1.2.2"
                "0557p76l8hj35r9zn1yv7c6x1c0qbrsffmg80n0yy8361ly3fs6b"))

(define rust-image-0.25.10
  (crate-source "image" "0.25.10"
                "0131b9fsd5grxf3lchfs2ci0rg8ga2mh1ygai7k2zh1k8cwq1aw5"))

(define rust-image-webp-0.2.4
  (crate-source "image-webp" "0.2.4"
                "1hz814csyi9283vinzlkix6qpnd6hs3fkw7xl6z2zgm4w7rrypjj"))

(define rust-imap-codec-2.0.0-alpha.10
  (crate-source "imap-codec" "2.0.0-alpha.10"
                "132m2csk1fg613r7ifdy7r1jf0zy26xqcdyh5b52h9blpd9qqi26"))

(define rust-imap-proto-0.17.0
  (crate-source "imap-proto" "0.17.0"
                "12x666sm48m8f4v1xxd6mfy81nkls5iig2irans4fiq7awyrdksw"))

(define rust-imap-types-2.0.0-alpha.8
  (crate-source "imap-types" "2.0.0-alpha.8"
                "06d8jm5nnmx5zhr3kapv80il0l8pla6662vb9ixymvlqp6dcz0g4"))

(define rust-imgref-1.12.2
  (crate-source "imgref" "1.12.2"
                "1msc8g8x8a9dy3l85ila4sijvnhr1rxrxsbjhqk1bawkm64lc6c9"))

(define rust-indexmap-1.9.3
  (crate-source "indexmap" "1.9.3"
                "16dxmy7yvk51wvnih3a3im6fp5lmx0wx76i03n06wyak6cwhw1xx"))

(define rust-indexmap-2.14.0
  (crate-source "indexmap" "2.14.0"
                "1na9z6f0d5pkjr1lgsni470v98gv2r7c41j8w48skr089x2yjrnl"))

(define rust-indexmap-2.14.2
  (crate-source "indexmap" "2.14.2"
                "0mf86hbjkkcd82cpq683bblbs0zwa8ndla96ci8p1ji6bl7ijknc"))

(define rust-indexmap-2.15.0
  (crate-source "indexmap" "2.15.0"
                "0y2bl7pvzwl5wqr79py3l3w7rmj2lsdy8x8sr4h2pcxdqprxkxvr"))

(define rust-indicatif-0.18.4
  (crate-source "indicatif" "0.18.4"
                "1sz9p1a7i0z666psqzjdpi8xa11icmnpfd4q4dyxm4ihh0ihyir5"))

(define rust-indicatif-0.18.6
  (crate-source "indicatif" "0.18.6"
                "037vk2cr5b0iwri5023wjyww7d4gqpjcf8f0g6x1mv5lsrn80cwl"))

(define rust-indoc-2.0.7
  (crate-source "indoc" "2.0.7"
                "01np60qdq6lvgh8ww2caajn9j4dibx9n58rvzf7cya1jz69mrkvr"))

(define rust-indoc-2.0.8
  (crate-source "indoc" "2.0.8"
                "1lc4agds9bqf3lin6kkz2jgmahaqwrkaq1fkij5fpzvcg68jcyx3"))

(define rust-inout-0.1.4
  (crate-source "inout" "0.1.4"
                "008xfl1jn9rxsq19phnhbimccf4p64880jmnpg59wqi07kk117w7"))

(define rust-inout-0.2.2
  (crate-source "inout" "0.2.2"
                "1iq39s01d3y56j2r6hf75yqhpa7s2ifwr316yzyi0879a9jcwl22"))

(define rust-inout-0.2.6
  (crate-source "inout" "0.2.6"
                "1ydvvz2v7pbgmaixjmhnbqf0a9mp84d6ngyx8bpkbhzzy09hqn1s"))

(define rust-instant-0.1.13
  (crate-source "instant" "0.1.13"
                "08h27kzvb5jw74mh0ajv0nv9ggwvgqm8ynjsn2sa9jsks4cjh970"))

(define rust-interpolate-name-0.2.4
  (crate-source "interpolate_name" "0.2.4"
                "0q7s5mrfkx4p56dl8q9zq71y1ysdj4shh6f28qf9gly35l21jj63"))

(define rust-ipnet-2.12.0
  (crate-source "ipnet" "2.12.0"
                "1qpq2y0asyv0jppw7zww9y96fpnpinwap8a0phhqqgyy3znnz3yr"))

(define rust-ipnet-2.12.3
  (crate-source "ipnet" "2.12.3"
                "0cy49pzixmxw6n885in5v86p1q480p6wdk022dwr8w09j5mnwz80"))

(define rust-is-docker-0.2.0
  (crate-source "is-docker" "0.2.0"
                "1cyibrv6817cqcpf391m327ss40xlbik8wxcv5h9pj9byhksx2wj"))

(define rust-is-executable-1.0.5
  (crate-source "is_executable" "1.0.5"
                "1i78ss45h94nwabbn6ki64a91djlli8zdwwbh56jj9kvhssbiaxs"))

(define rust-is-terminal-0.4.17
  (crate-source "is-terminal" "0.4.17"
                "0ilfr9n31m0k6fsm3gvfrqaa62kbzkjqpwcd9mc46klfig1w2h1n"))

(define rust-is-terminal-polyfill-1.70.2
  (crate-source "is_terminal_polyfill" "1.70.2"
                "15anlc47sbz0jfs9q8fhwf0h3vs2w4imc030shdnq54sny5i7jx6"))

(define rust-is-wsl-0.4.0
  (crate-source "is-wsl" "0.4.0"
                "19bs5pq221d4bknnwiqqkqrnsx2in0fsk8fylxm1747iim4hjdhp"))

(define rust-iter-chunks-0.3.0
  (crate-source "iter-chunks" "0.3.0"
                "081gyvs6352crx6sr5nrqifl88wkrw5nrqrifsanvcag671r886k"))

(define rust-itertools-0.13.0
  (crate-source "itertools" "0.13.0"
                "11hiy3qzl643zcigknclh446qb9zlg4dpdzfkjaa9q9fqpgyfgj1"))

(define rust-itertools-0.14.0
  (crate-source "itertools" "0.14.0"
                "118j6l1vs2mx65dqhwyssbrxpawa90886m3mzafdvyip41w2q69b"))

(define rust-itertools-0.15.0
  (crate-source "itertools" "0.15.0"
                "1p412hriqm4kxn7x1539vz2p5c5s1v2m36m4kis2ai4dyn9syjwb"))

(define rust-itoa-1.0.18
  (crate-source "itoa" "1.0.18"
                "10jnd1vpfkb8kj38rlkn2a6k02afvj3qmw054dfpzagrpl6achlg"))

(define rust-itoa-1.0.19
  (crate-source "itoa" "1.0.19"
                "1m44ca6ihrapjhlfy1vn4zj207qyhizbv0c1iwgnr6ksc575gl9v"))

(define rust-jiff-0.2.28
  (crate-source "jiff" "0.2.28"
                "00lixngcc7amh2fcsxfr0z38j06lllhapz192biv1qj97q1x60s6"))

(define rust-jiff-0.2.46
  (crate-source "jiff" "0.2.46"
                "0zsak2pdr6j7krzv8jwn41nw23fmzqfbdy2vk2wrlfyv6iiwcp8p"))

(define rust-jiff-1.1.1
  (crate-source "jiff" "1.1.1"
                "1v62fx52glmbljghkjqwg3nxgwfbkzc5hbh8sjs2fm7x9ml96lwx"))

(define rust-jiff-core-0.1.8
  (crate-source "jiff-core" "0.1.8"
                "06rc38qrwph31vvdzixqvyfrb8myykijsf9yifdh35z5j81bi6g5"))

(define rust-jiff-core-1.1.1
  (crate-source "jiff-core" "1.1.1"
                "0b76pj63743n0rk8vm7r4xs77bya43fm32znd44jayby5bq1iydi"))

(define rust-jiff-static-0.2.28
  (crate-source "jiff-static" "0.2.28"
                "0irbhfh2f4i9w5l53jcmh6ssnhdd92wfy76978chgwnxilvk4bbq"))

(define rust-jiff-static-0.2.46
  (crate-source "jiff-static" "0.2.46"
                "1fpiakx7mcjapb2q0mqqin7xw6v0ahw7wycd8fy58wyl8xsszcf7"))

(define rust-jiff-static-1.1.1
  (crate-source "jiff-static" "1.1.1"
                "06w5pdblwggrf66sgbg4050b9kcps6mbfv6x00qgh5npag9l74xm"))

(define rust-jiff-tzdb-0.1.10
  (crate-source "jiff-tzdb" "0.1.10"
                "1wh8738bn09kj9vzvpj8kvfkmwx9gdh9f8z8c2yna917rjigr009"))

(define rust-jiff-tzdb-1.0.0
  (crate-source "jiff-tzdb" "1.0.0"
                "1z1srzss9rngld9aarrkb8a7gjwj8gc1symv6d5a8xd8d0dimrqj"))

(define rust-jiff-tzdb-platform-0.1.3
  (crate-source "jiff-tzdb-platform" "0.1.3"
                "1s1ja692wyhbv7f60mc0x90h7kn1pv65xkqi2y4imarbmilmlnl7"))

(define rust-jiff-tzdb-platform-1.0.0
  (crate-source "jiff-tzdb-platform" "1.0.0"
                "03j24mjzbgs8yphn0p4pmfki8lsh0p478wlw337zda6gmy2b4rfw"))

(define rust-jni-0.22.4
  (crate-source "jni" "0.22.4"
                "161lza8gz071h22pgyqyx4n91ixd691z2dbb1pq2g97k5i49mzay"))

(define rust-jni-0.22.5
  (crate-source "jni" "0.22.5"
                "0d5gbgc308gfpmwp39sgvd7bbmada9jpfyf2f4jjvwk45nnycj22"))

(define rust-jni-macros-0.22.4
  (crate-source "jni-macros" "0.22.4"
                "18v02mcn5c7mb2yw6r930xg6ynsn7hwkxv8z2kdhn3qprjn0j0d0"))

(define rust-jni-macros-0.22.5
  (crate-source "jni-macros" "0.22.5"
                "1y9qzca1il0nhf6khg7nylnmk428sliagknjr3ar24rlj775h8k7"))

(define rust-jni-sys-0.3.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "jni-sys" "0.3.1"
                "0n1j8fbz081w1igfrpc79n6vgm7h3ik34nziy5fjgq5nz7hm59j1"))

(define rust-jni-sys-0.4.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "jni-sys" "0.4.1"
                "1wlahx6f2zhczdjqyn8mk7kshb8x5vsd927sn3lvw41rrf47ldy6"))

(define rust-jni-sys-macros-0.4.1
  (crate-source "jni-sys-macros" "0.4.1"
                "0r32gbabrak15a7p487765b5wc0jcna2yv88mk6m1zjqyi1bkh1q"))

(define rust-jobserver-0.1.34
  (crate-source "jobserver" "0.1.34"
                "0cwx0fllqzdycqn4d6nb277qx5qwnmjdxdl0lxkkwssx77j3vyws"))

(define rust-jobserver-0.1.35
  (crate-source "jobserver" "0.1.35"
                "1crwgbb0wjph42ni4hqryjxlv4vlr0hyk81g76id9fpa56ysq00w"))

(define rust-jobserver-0.1.36
  (crate-source "jobserver" "0.1.36"
                "1qhvlsb4gmdapmk9szfp4jqwq3xpa33rw7624nlyx7amgly2pkd1"))

(define rust-js-sys-0.3.103
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "js-sys" "0.3.103"
                "00lib0b6hqmw56r2hjp7xrv730qacslirbkdlhvmi39zvgy4pd2k"))

(define rust-js-sys-0.3.107
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "js-sys" "0.3.107"
                "0fjdb084avbdxqb6n14lzszwn91wg88npasfym7bz2q9ahhrvh4d"))

(define rust-js-sys-0.3.99
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "js-sys" "0.3.99"
                "04azrzsz91gr5s3z0ij36lz0kj9ry4lw3jz0mmbiwb251rsc8aql"))

(define rust-khronos-api-3.1.0
  (crate-source "khronos_api" "3.1.0"
                "1p0xj5mlbagqyvvnv8wmv3cr7l9y1m153888pxqwg3vk3mg5inz2"))

(define rust-konst-0.4.3
  (crate-source "konst" "0.4.3"
                "07fbpslpn69dq3nmskvbsscl0savg644k8glnsd2ymp3hzwdaq7n"))

(define rust-konst-proc-macros-0.4.1
  (crate-source "konst_proc_macros" "0.4.1"
                "0si52sx4v0nk0ffz4pyakvrc20b4bnfs0kkan54vvzfmv3hs4dz0"))

(define rust-kurbo-0.13.2
  (crate-source "kurbo" "0.13.2"
                "1v9p0b655a3m4s4mh6b55cdz6pzmhj1mi4a06a4bmhrij8c5a6fq"))

(define rust-lazy-static-1.5.0
  (crate-source "lazy_static" "1.5.0"
                "1zk6dqqni0193xg6iijh7i3i44sryglwgvx20spdvwk3r6sbrlmv"))

(define rust-lazy-static-1.5.1
  (crate-source "lazy_static" "1.5.1"
                "1yqaqmp510xw2ldpw88mx9b5s5qj8flb4rw0wd9ks1zpk9j0z1r0"))

(define rust-leb128fmt-0.1.0
  (crate-source "leb128fmt" "0.1.0"
                "1chxm1484a0bly6anh6bd7a99sn355ymlagnwj3yajafnpldkv89"))

(define rust-lebe-0.5.3
  (crate-source "lebe" "0.5.3"
                "1f459clndzzm35nyd15vj5dlasyagfasp7hcgl6lh2b658rs6ybs"))

(define rust-lexical-core-1.0.6
  (crate-source "lexical-core" "1.0.6"
                "1555cjyj1hb6wxh3n54cn7r55jxinxg4a13klxapx03z4xd153bx"))

(define rust-lexical-parse-float-1.0.6
  (crate-source "lexical-parse-float" "1.0.6"
                "0mpapd5cp4s5f1lsr46nq8d0fx5nkbwvbp1p06y51xfnzcrg5aaj"))

(define rust-lexical-parse-integer-1.0.6
  (crate-source "lexical-parse-integer" "1.0.6"
                "0d4v93wabi45vi759jhszrs2h6rw637grcnpdjcrrhdriygh6yls"))

(define rust-lexical-util-1.0.7
  (crate-source "lexical-util" "1.0.7"
                "05zdvc2wfhm7ndszhdsvcpxbk707amhsdmhvbpxi6kxidc9ds116"))

(define rust-lexical-write-float-1.0.6
  (crate-source "lexical-write-float" "1.0.6"
                "0qb3pgd5bbhl3g9znkk6h6mljhmlrqfvpazv2pa8hc81gk43ii2h"))

(define rust-lexical-write-integer-1.0.6
  (crate-source "lexical-write-integer" "1.0.6"
                "1pql9sn4xkz9rpxxjry8jax5qd0270sssz1pjrbjspa732k53620"))

(define rust-libadwaita-0.9.2
  (crate-source "libadwaita" "0.9.2"
                "1yivylbik000y0ff5k3hjy5mqwghjj6l8yqm3xdlnahqcw791fc5"))

(define rust-libadwaita-sys-0.9.2
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libadwaita-sys" "0.9.2"
                "1kcw0yc235d1bdzxvsv35f56zv0r9i5bshckm4m8b2dk89vc5lr8"))

(define rust-libblur-0.14.10
  (crate-source "libblur" "0.14.10"
                "1694hr7ansinlk5n83kchx3h23x5svxq0j316g2r8g7rmxaxfiqm"))

(define rust-libc-0.2.186
  (crate-source "libc" "0.2.186"
                "0rnyhzjyqq9x56skkllbjzzzwym3r61lq3l4hqj64v71gw0r3av8"))

(define rust-libc-0.2.189
  (crate-source "libc" "0.2.189"
                "1whjfs375vlng2q6yrbzs73cvp5lm3w1n2gfqajb2vgf7zg3xbry"))

(define rust-libc-0.2.191
  (crate-source "libc" "0.2.191"
                "02i4j7pjh129y92rijaia4576131fa2xjsii1dc3c1fnlv4qgkb5"))

(define rust-libfuzzer-sys-0.4.13
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libfuzzer-sys" "0.4.13"
                "1li9z5q55wi81zzyifm7a4rw1xvcclsnqsqbkbvrk86bl50jzzd9"))

(define rust-libgit2-sys-0.18.5+1.9.4
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libgit2-sys" "0.18.5+1.9.4"
                "18lwqnhy7qxg4iw24s1a0n7aj7qbnryry1iy0w32k4f1xbk6lp80"))

(define rust-libgit2-sys-0.18.8+1.9.7
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libgit2-sys" "0.18.8+1.9.7"
                "0l3vm5g59zl7r7aw7zpms922j78imdlyv219zg1rnj6p4n5mcz3z"))

(define rust-libloading-0.8.9
  (crate-source "libloading" "0.8.9"
                "0mfwxwjwi2cf0plxcd685yxzavlslz7xirss3b9cbrzyk4hv1i6p"))

(define rust-libm-0.2.16
  (crate-source "libm" "0.2.16"
                "10brh0a3qjmbzkr5mf5xqi887nhs5y9layvnki89ykz9xb1wxlmn"))

(define rust-libredox-0.1.17
  (crate-source "libredox" "0.1.17"
                "1ly9hnhiy0f6ccnlg3h8lca9smvv268gj5iwia4gnm10rsxbcaph"))

(define rust-libredox-0.1.18
  (crate-source "libredox" "0.1.18"
                "0lj6dqz0pzwm32zqss320bhjryg7vymkxa575pzhc7ig6jg2ahy9"))

(define rust-libredox-0.1.25
  (crate-source "libredox" "0.1.25"
                "078pc91l1c1w9hbzi7m4ph5qjnk4i2zgsqhg4hx80yh7yv591zv1"))

(define rust-libsecret-0.9.0
  (crate-source "libsecret" "0.9.0"
                "0d93inf4yf39drr3qhc6m19n19ax3rj3w10lsbvf00xkhhigncdm"))

(define rust-libsecret-sys-0.9.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libsecret-sys" "0.9.0"
                "16l5lbzhkiv6lynm2xbq0bgj4h82zi46vfwwamqp2lc1mc8p8iw0"))

(define rust-libsodium-sys-0.2.7
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libsodium-sys" "0.2.7"
                "1zcjka23grayr8kjrgbada6vwagp0kkni9m45v0gpbanrn3r6xvb"))

(define rust-libspa-0.10.0
  (crate-source "libspa" "0.10.0"
                "0kkx5wb1s2wwl65ql76n9hyb06xy3f6z3bq40vqyfx6n56zg6299"))

(define rust-libspa-sys-0.10.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libspa-sys" "0.10.0"
                "1nkx02mv2haxwb74vhk82ld1ykc4xjppbkzkhs282m6a9xv55bb9"))

(define rust-libsqlite3-sys-0.35.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libsqlite3-sys" "0.35.0"
                "0gy1m6j1l94fxsirzp4h4rkrksf78rz7jy3px57qd1rcd8m1hg0k"))

(define rust-libsqlite3-sys-0.40.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libsqlite3-sys" "0.40.0"
                "05b21jgwzpk2aljq209k5cm18vrrlzq3426r1hmjc4ky1c3njvmh"))

(define rust-libssh2-sys-0.3.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libssh2-sys" "0.3.1"
                "1f8i31h3666rl6sq7v64ajdq03hmylkh6c1vaf9828aaml2ly3i2"))

(define rust-libssh2-sys-0.3.4
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libssh2-sys" "0.3.4"
                "0cyjrkrivr18344mgb6x56nll1cz3rzmzcq4nf9srbpn4nqs1rgw"))

(define rust-libwebp-sys-0.9.6
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libwebp-sys" "0.9.6"
                "0cv7hxzh9p66q5c4ay30bvffh0y66abwmr2nliscwrbigkgk1kal"))

(define rust-libz-sys-1.1.29
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libz-sys" "1.1.29"
                "1n98kqya7a7a0cxf5n5z3g13rj7a1vqxynk2xc7bja1qfxbrdg45"))

(define rust-libz-sys-1.1.33
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "libz-sys" "1.1.33"
                "0ic0jc13vgz6fwcm12p7ss5bvl09mbkl52c2ip3v1ni18fgzbqzy"))

(define rust-linebender-resource-handle-0.1.1
  (crate-source "linebender_resource_handle" "0.1.1"
                "1x34mrmqan0m3m9xf2iy6vpkcx6vwiiyzm2g3ixqdi56rimzz9fl"))

(define rust-linktime-proc-macro-0.2.0
  (crate-source "linktime-proc-macro" "0.2.0"
                "1vnngxavw3fghbbpjv79g6v5ysk6bb49571l24nh18f2hcrhlywc"))

(define rust-linux-raw-sys-0.12.1
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "linux-raw-sys" "0.12.1"
                "0lwasljrqxjjfk9l2j8lyib1babh2qjlnhylqzl01nihw14nk9ij"))

(define rust-linux-raw-sys-0.4.15
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "linux-raw-sys" "0.4.15"
                "1aq7r2g7786hyxhv40spzf2nhag5xbw2axxc1k8z5k1dsgdm4v6j"))

(define rust-litemap-0.8.2
  (crate-source "litemap" "0.8.2"
                "1w7628bc7wwcxc4n4s5kw0610xk06710nh2hn5kwwk2wa91z9nlj"))

(define rust-litemap-0.8.3
  (crate-source "litemap" "0.8.3"
                "1bpgpj87560hmckh3875fbahpmfxbk4g8pzns84h3ykf3nfx3na7"))

(define rust-litrs-1.1.0
  (crate-source "litrs" "1.1.0"
                "0xc15nqb4hw0k9m0m4bdm55cj6gynbr7jrg6msgm5kj7isbi9dh2"))

(define rust-locale-config-0.3.0
  (crate-source "locale_config" "0.3.0"
                "0d399alr1i7h7yji4vydbdbzd8hp0xaykr7h4rn3yj7l2rdw7lh8"))

(define rust-lock-api-0.4.14
  (crate-source "lock_api" "0.4.14"
                "0rg9mhx7vdpajfxvdjmgmlyrn20ligzqvn8ifmaz7dc79gkrjhr2"))

(define rust-lockable-0.2.0
  (crate-source "lockable" "0.2.0"
                "107g2gh4xyjmlxj9mvp1ggxlfcq3ln4bi8rh8xxinwap7lcka3rv"))

(define rust-log-0.4.30
  (crate-source "log" "0.4.30"
                "1rd6sw3gv9hb93464w7x3sip99zf8sjagm662r2ckg14b1lcavk1"))

(define rust-log-0.4.33
  (crate-source "log" "0.4.33"
                "1bd9dmk22pxgnf0h0slba6rz99zb0a0b2mdhpk8p92bp26ycbvhc"))

(define rust-log-0.4.35
  (crate-source "log" "0.4.35"
                "0p002750b2hab9bnlxxrvk5g9dvyaf23kiy39s6wsi6s29nzh5ax"))

(define rust-loop9-0.1.5
  (crate-source "loop9" "0.1.5"
                "0qphc1c0cbbx43pwm6isnwzwbg6nsxjh7jah04n1sg5h4p0qgbhg"))

(define rust-lru-0.14.0
  (crate-source "lru" "0.14.0"
                "160ivb75982rdarpals1d9cxcfjlixl7kwx6k7ghpwamc48cg34z"))

(define rust-lru-0.16.4
  (crate-source "lru" "0.16.4"
                "0fgg35wrpfdrkv9hcabkg92g3sv4867g1rir7ay9lq1zs3ayhrkz"))

(define rust-lru-slab-0.1.2
  (crate-source "lru-slab" "0.1.2"
                "0m2139k466qj3bnpk66bwivgcx3z88qkxvlzk70vd65jq373jaqi"))

(define rust-lru-slab-0.1.3
  (crate-source "lru-slab" "0.1.3"
                "07y5xcnggc4f2ki68kzj93aycjc5z0j8y7scs4f31zx66yc4cl20"))

(define rust-lucene-query-builder-0.3.0
  (crate-source "lucene_query_builder" "0.3.0"
                "073jx1djvg4aazx8hd5hf7glmvjfd2jjmgp2b6m54y49hk8518h6"))

(define rust-lucene-query-builder-rs-derive-0.3.0
  (crate-source "lucene_query_builder_rs_derive" "0.3.0"
                "1rnk37ywq8dkyh31azra6pl3ba3rli8dxqawghc8rhfv92rbpslp"))

(define rust-lzzzz-2.0.0
  (crate-source "lzzzz" "2.0.0"
                "1npgzkd6ybgqpwlhxsljmcyavbd7yafd8py8war9210zvwpblhpv"))

(define rust-mac-address-1.2.2
  (crate-source "mac_address" "1.2.2"
                "0aaakg5028x32qnsrdyda44p5ibdg93f9khgbvvd3qrl61blw16w"))

(define rust-mac-notification-sys-0.6.16
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "mac-notification-sys" "0.6.16"
                "19a4qk5yri4x24yk3j4m05ad97c3wjyvw23vg3qfxlsks12d8hip"))

(define rust-mach2-0.4.3
  (crate-source "mach2" "0.4.3"
                "0i6vcnbq5v51whgyidzhf7cbxqrmj2nkw8z0m2ib02rc60mjhh6n"))

(define rust-mailparse-0.19.0
  (crate-source "mailparse" "0.19.0"
                "0vm4gm55kjkab9qx6g5m80fc7gmlgji6cdlifc3gi7vcbylzznll"))

(define rust-malloc-buf-0.0.6
  (crate-source "malloc_buf" "0.0.6"
                "1jqr77j89pwszv51fmnknzvd53i1nkmcr8rjrvcxhm4dx1zr1fv2"))

(define rust-matchers-0.2.0
  (crate-source "matchers" "0.2.0"
                "1sasssspdj2vwcwmbq3ra18d3qniapkimfcbr47zmx6750m5llni"))

(define rust-matchit-0.8.4
  (crate-source "matchit" "0.8.4"
                "1hzl48fwq1cn5dvshfly6vzkzqhfihya65zpj7nz7lfx82mgzqa7"))

(define rust-maybe-async-0.2.11
  (crate-source "maybe-async" "0.2.11"
                "036anp4dzz7sjgdq3zfwzf52ggblpbx1sivlvg2ssq5dhjip6s3l"))

(define rust-maybe-owned-0.3.4
  (crate-source "maybe-owned" "0.3.4"
                "1d3sqiv59i06k73x6p7mf294zgdfb2qkky127ipfnjj9mr9wgb2g"))

(define rust-maybe-rayon-0.1.1
  (crate-source "maybe-rayon" "0.1.1"
                "06cmvhj4n36459g327ng5dnj8d58qs472pv5ahlhm7ynxl6g78cf"))

(define rust-md-5-0.11.0
  (crate-source "md-5" "0.11.0"
                "166yqj8b11pawpys7knnn77cr618cby2iywpp0dq4dh3b4gl9dk9"))

(define rust-memchr-2.8.1
  (crate-source "memchr" "2.8.1"
                "1n448jx01h5z2xknj6x2dhxgr8s8fb717cf6vfqj5lmhkpj7m53b"))

(define rust-memchr-2.8.3
  (crate-source "memchr" "2.8.3"
                "161xa63ipfanf8v3nb82xd5hqgydv55nzw59wyngqbz6alfaz2yg"))

(define rust-memchr-2.8.4
  (crate-source "memchr" "2.8.4"
                "0dpbhrfz8165pbmsc9rfiqdi5ck5i26hzh2y1d9b2z513ydxfrj5"))

(define rust-memmap2-0.9.12
  (crate-source "memmap2" "0.9.12"
                "0my158ms3h2akj1l8bzabwjz1v9jkw8klcg82am2bk4yb8as233b"))

(define rust-memoffset-0.9.1
  (crate-source "memoffset" "0.9.1"
                "12i17wh9a9plx869g7j4whf62xw68k5zd4k0k5nh6ys5mszid028"))

(define rust-microfft-0.4.0
  (crate-source "microfft" "0.4.0"
                "0dvnq3mwdqia3kccd1b1k0cggbflpxvm30s3acc16mfsfhpgqkxh"))

(define rust-mime-0.3.17
  (crate-source "mime" "0.3.17"
                "16hkibgvb9klh0w0jk5crr5xv90l3wlf77ggymzjmvl1818vnxv8"))

(define rust-mime-0.3.18
  (crate-source "mime" "0.3.18"
                "18dzfqp5gaza7lg8qqpq1xh83zw79b1al3zryaacy5w1krd8z16m"))

(define rust-mime-guess-2.0.5
  (crate-source "mime_guess" "2.0.5"
                "03jmg3yx6j39mg0kayf7w4a886dl3j15y8zs119zw01ccy74zi7p"))

(define rust-minimal-lexical-0.2.1
  (crate-source "minimal-lexical" "0.2.1"
                "16ppc5g84aijpri4jzv14rvcnslvlpphbszc7zzp6vfkddf4qdb8"))

(define rust-miniz-oxide-0.8.9
  (crate-source "miniz_oxide" "0.8.9"
                "05k3pdg8bjjzayq3rf0qhpirq9k37pxnasfn4arbs17phqn6m9qz"))

(define rust-miniz-oxide-0.9.1
  (crate-source "miniz_oxide" "0.9.1"
                "0k2bgjzk2sbsynpsv4wizwxbqp6vs7g08y5anbkrh3l6a15bqgxn"))

(define rust-mio-1.2.1
  (crate-source "mio" "1.2.1"
                "1nkggmrlnjs93w8rja4lvjj4aml1xqahgimv1h0p7d373kvhmg82"))

(define rust-mio-1.2.2
  (crate-source "mio" "1.2.2"
                "09y4b7gc42ymgssshh8sz6gs3y5r8bbigqaw2c4snh6fy5qmrmih"))

(define rust-mio-1.2.5
  (crate-source "mio" "1.2.5"
                "0jlwrib8a3yp5h4j9s8z6qyh9k50lp8fjh38rmrsbc027y81lli0"))

(define rust-mio-1.2.6
  (crate-source "mio" "1.2.6"
                "02ywxgxcxzyr1y8xh5j9xygsz77hrgij8bb7q2s1cs2700p2ip1c"))

(define rust-mockall-0.14.0
  (crate-source "mockall" "0.14.0"
                "02v2gfdz5s927hqsz9qh6lchhiyh5wvyb6077nvcdyd5k109d3gm"))

(define rust-mockall-derive-0.14.0
  (crate-source "mockall_derive" "0.14.0"
                "1gvddfzazipxi8mcn0iqrljzqq2jxrwam1dki3hrnsnsdmqwwhfa"))

(define rust-moxcms-0.8.1
  (crate-source "moxcms" "0.8.1"
                "0jz4fd5f7pdn1rngqc96lxriqjkym1lswdhdbjr037s8p9ac31dv"))

(define rust-moxcms-0.8.2
  (crate-source "moxcms" "0.8.2"
                "148ily5j1qidv6z0rcamzb3mhlsx1bwjjgsjaj8cyk5gw8nwffy4"))

(define rust-mpd-0.1.0.218e1af
  ;; TODO REVIEW: Define standalone package if this is a workspace.
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/htkhiem/rust-mpd.git")
          (commit "218e1af6c44e08101b3c99f0df0fe1d10c3702b4")))
    (file-name (git-file-name "rust-mpd" "0.1.0.218e1af"))
    (sha256 (base32 "1z9sslnd06xhw9kyvfn17n48rkn2bis6hxlyihx6b0j5iimciwrc"))))

(define rust-mpris-server-0.8.1
  (crate-source "mpris-server" "0.8.1"
                "1bjh0xk74j3mbz9ib4zk134g5v5f6qzdllda6i7kkbr7fwic52q5"))

(define rust-multiversion-no-op-1.0.0
  (crate-source "multiversion_no_op" "1.0.0"
                "03d2k7xk7vky38q48h08miw4jca34ymckggnrqggn60vlddvagvl"))

(define rust-musicbrainz-rs-0.12.0
  (crate-source "musicbrainz_rs" "0.12.0"
                "1wwx1zg1cjs7dn7c7m8gg8drpvaryyzi6fbqjb6xf3gnw3bkqmlm"))

(define rust-naga-30.0.2
  (crate-source "naga" "30.0.2"
                "0qyig8h0n0bifw8jyj7zdqcpwa2xl9kdmxix2kfzzh16pxid63gx"))

(define rust-naga-types-30.0.2
  (crate-source "naga-types" "30.0.2"
                "0v8w4cg5wgy5d74rxywhsb0pqyb9k0d12r9mifqwywxnzrq42iql"))

(define rust-native-tls-0.2.18
  (crate-source "native-tls" "0.2.18"
                "1wmv0g5p6jwyyslyw88w5fv9kc9qvjd1hi2d4sfl4qm19vhh0ma6"))

(define rust-ndk-0.9.0
  (crate-source "ndk" "0.9.0"
                "1m32zpmi5w1pf3j47k6k5fw395dc7aj8d0mdpsv53lqkprxjxx63"))

(define rust-ndk-context-0.1.1
  (crate-source "ndk-context" "0.1.1"
                "12sai3dqsblsvfd1l1zab0z6xsnlha3xsfl7kagdnmj3an3jvc17"))

(define rust-ndk-sys-0.6.0+11769913
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "ndk-sys" "0.6.0+11769913"
                "0wx8r6pji20if4xs04g73gxl98nmjrfc73z0v6w1ypv6a4qdlv7f"))

(define rust-new-debug-unreachable-1.0.6
  (crate-source "new_debug_unreachable" "1.0.6"
                "11phpf1mjxq6khk91yzcbd3ympm78m3ivl7xg6lg2c0lf66fy3k5"))

(define rust-nix-0.29.0
  (crate-source "nix" "0.29.0"
                "0ikvn7s9r2lrfdm3mx1h7nbfjvcc6s9vxdzw7j5xfkd2qdnp9qki"))

(define rust-nix-0.30.1
  (crate-source "nix" "0.30.1"
                "1dixahq9hk191g0c2ydc0h1ppxj0xw536y6rl63vlnp06lx3ylkl"))

(define rust-nix-0.31.3
  (crate-source "nix" "0.31.3"
                "0gbwnjfny9rq9hl5bz4ry520n9rnfknna4bg88n66f7zx3yx486g"))

(define rust-nix-0.31.4
  (crate-source "nix" "0.31.4"
                "1xz7bg7jb612vcn77vz43rkaw96qrl8iz0fsfhr4yfwd2kl1rj1b"))

(define rust-nix-0.32.0
  (crate-source "nix" "0.32.0"
                "1p0vb0zv2aam7kw6qfd6p7xcdszc2p3zwrzan869kx019z9hwwvp"))

(define rust-no-std-io2-0.9.4
  (crate-source "no_std_io2" "0.9.4"
                "00w0ggkaaacbwiv4qw188ih5llmhf53qgp20wk5gdyrldldvv2j1"))

(define rust-nohash-hasher-0.2.0
  (crate-source "nohash-hasher" "0.2.0"
                "0lf4p6k01w4wm7zn4grnihzj8s7zd5qczjmzng7wviwxawih5x9b"))

(define rust-nom-7.1.3
  (crate-source "nom" "7.1.3"
                "0jha9901wxam390jcf5pfa0qqfrgh8li787jx2ip0yk5b8y9hwyj"))

(define rust-nom-8.0.0
  (crate-source "nom" "8.0.0"
                "01cl5xng9d0gxf26h39m0l8lprgpa00fcc75ps1yzgbib1vn35yz"))

(define rust-noop-proc-macro-0.3.0
  (crate-source "noop_proc_macro" "0.3.0"
                "1j2v1c6ric4w9v12h34jghzmngcwmn0hll1ywly4h6lcm4rbnxh6"))

(define rust-normalize-line-endings-0.3.0
  (crate-source "normalize-line-endings" "0.3.0"
                "1gp52dfn2glz26a352zra8h04351icf0fkqzw1shkwrgh1vpz031"))

(define rust-notify-rust-4.19.1
  (crate-source "notify-rust" "4.19.1"
                "0ipgnjwx00pi5ldfaf8yrzpqcr8qibkr5hpvkyyqy0rrqlpbz3i1"))

(define rust-ntapi-0.4.3
  (crate-source "ntapi" "0.4.3"
                "1bl0d73avwla7laa4pkqvzvifjbs0avg65w01zxjydgx3likbcy3"))

(define rust-nu-ansi-term-0.50.3
  (crate-source "nu-ansi-term" "0.50.3"
                "1ra088d885lbd21q1bxgpqdlk1zlndblmarn948jz2a40xsbjmvr"))

(define rust-num-0.4.3
  (crate-source "num" "0.4.3"
                "08yb2fc1psig7pkzaplm495yp7c30m4pykpkwmi5bxrgid705g9m"))

(define rust-num-bigint-0.4.8
  (crate-source "num-bigint" "0.4.8"
                "0ry3xjal8f5xhdinani268ci13h14mf7j4w0y1gflfzhw3knk7n8"))

(define rust-num-bigint-0.5.1
  (crate-source "num-bigint" "0.5.1"
                "1h77ycws79m3j1s68jq5pvaiifi9z4b76cjhwqw042m8q05q5rwk"))

(define rust-num-complex-0.4.6
  (crate-source "num-complex" "0.4.6"
                "15cla16mnw12xzf5g041nxbjjm9m85hdgadd5dl5d0b30w9qmy3k"))

(define rust-num-conv-0.2.2
  (crate-source "num-conv" "0.2.2"
                "0hg4f9bwmy7cwpxdkm165dmkfc8jhkkayci234jsmi5ssb33j5sj"))

(define rust-num-cpus-1.17.0
  (crate-source "num_cpus" "1.17.0"
                "0fxjazlng4z8cgbmsvbzv411wrg7x3hyxdq8nxixgzjswyylppwi"))

(define rust-num-derive-0.4.2
  (crate-source "num-derive" "0.4.2"
                "00p2am9ma8jgd2v6xpsz621wc7wbn1yqi71g15gc3h67m7qmafgd"))

(define rust-num-enum-0.7.6
  (crate-source "num_enum" "0.7.6"
                "09kg0c2y08npdv0c9dbm4m9a9wz8w2qaiqqxl4gj3v22hj1wl2sx"))

(define rust-num-enum-derive-0.7.6
  (crate-source "num_enum_derive" "0.7.6"
                "1y0x9z49s27vdas6mglqbv02sgkdmbr8ns2kwspzrp2ra81rh2b8"))

(define rust-num-integer-0.1.46
  (crate-source "num-integer" "0.1.46"
                "13w5g54a9184cqlbsq80rnxw4jj4s0d8wv75jsq5r2lms8gncsbr"))

(define rust-num-integer-0.1.47
  (crate-source "num-integer" "0.1.47"
                "02z1p3azy6p10n99skrab4a6hhfd4amf2i9gm8sxqd1p9dfxkqkw"))

(define rust-num-iter-0.1.46
  (crate-source "num-iter" "0.1.46"
                "12q4x0lp9l6bvsak1p5q24lvfzl99ak9vzmwhqbwksm1d6yh0a69"))

(define rust-num-rational-0.4.2
  (crate-source "num-rational" "0.4.2"
                "093qndy02817vpgcqjnj139im3jl7vkq4h68kykdqqh577d18ggq"))

(define rust-num-threads-0.1.7
  (crate-source "num_threads" "0.1.7"
                "1ngajbmhrgyhzrlc4d5ga9ych1vrfcvfsiqz6zv0h2dpr2wrhwsw"))

(define rust-num-threads-0.1.8
  (crate-source "num_threads" "0.1.8"
                "1m1743lc8mycn2hiaihgn9wjry9fws6ja5aipkhzjqb811acdg6a"))

(define rust-num-traits-0.2.19
  (crate-source "num-traits" "0.2.19"
                "0h984rhdkkqd4ny9cif7y2azl3xdfb7768hb9irhpsch4q3gq787"))

(define rust-objc-0.2.7
  (crate-source "objc" "0.2.7"
                "1cbpf6kz8a244nn1qzl3xyhmp05gsg4n313c9m3567625d3innwi"))

(define rust-objc-foundation-0.1.1
  (crate-source "objc-foundation" "0.1.1"
                "1y9bwb3m5fdq7w7i4bnds067dhm4qxv4m1mbg9y61j9nkrjipp8s"))

(define rust-objc-id-0.1.1
  (crate-source "objc_id" "0.1.1"
                "0fq71hnp2sdblaighjc82yrac3adfmqzhpr11irhvdfp9gdlsbf9"))

(define rust-objc-sys-0.3.5
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "objc-sys" "0.3.5"
                "0423gry7s3rmz8s3pzzm1zy5mdjif75g6dbzc2lf2z0c77fipffd"))

(define rust-objc2-0.5.3
  (crate-source "objc2" "0.5.3"
                "02zxgk9dyd7m0cncsi9chmlf203rw069pyldd3vpq7cgmw54km8r"))

(define rust-objc2-0.6.4
  (crate-source "objc2" "0.6.4"
                "17x8qpl512frscfqbmgjr20kg3y4r0xdqxphja17dz5f0znsh4is"))

(define rust-objc2-0.6.5
  (crate-source "objc2" "0.6.5"
                "1y41g7xhc3idzymsgr5vh414xzl43jp5cs39ayaaxpv78yyrp108"))

(define rust-objc2-app-kit-0.2.2
  (crate-source "objc2-app-kit" "0.2.2"
                "1zqyi5l1bm26j1bgmac9783ah36m5kcrxlqp5carglnpwgcrms74"))

(define rust-objc2-app-kit-0.3.2
  (crate-source "objc2-app-kit" "0.3.2"
                "132ijwni8lsi8phq7wnmialkxp46zx998fns3zq5np0ya1mr77nl"))

(define rust-objc2-cloud-kit-0.2.2
  (crate-source "objc2-cloud-kit" "0.2.2"
                "02dhjvmcq8c2bwj31jx423jygif1scs9f0lmlab0ayhw75b3ppbl"))

(define rust-objc2-contacts-0.2.2
  (crate-source "objc2-contacts" "0.2.2"
                "12a8m927xrrxa54xhqhqnkkl1a6l07pyrpnqfk9jz09kkh755zx5"))

(define rust-objc2-core-data-0.2.2
  (crate-source "objc2-core-data" "0.2.2"
                "1vvk8zjylfjjj04dzawydmqqz5ajvdkhf22cnb07ihbiw14vyzv1"))

(define rust-objc2-core-foundation-0.3.2
  (crate-source "objc2-core-foundation" "0.3.2"
                "0dnmg7606n4zifyjw4ff554xvjmi256cs8fpgpdmr91gckc0s61a"))

(define rust-objc2-core-graphics-0.3.2
  (crate-source "objc2-core-graphics" "0.3.2"
                "01x8413pxq0m5rwidlaczni8v5cz9dc3xqzq8l9zlpl9cv8cj8p0"))

(define rust-objc2-core-image-0.2.2
  (crate-source "objc2-core-image" "0.2.2"
                "102csfb82zi2sbzliwsfd589ckz0gysf7y6434c9zj97lmihj9jm"))

(define rust-objc2-core-location-0.2.2
  (crate-source "objc2-core-location" "0.2.2"
                "10apgsrigqryvi4rcc0f6yfjflvrl83f4bi5hkr48ck89vizw300"))

(define rust-objc2-encode-4.1.0
  (crate-source "objc2-encode" "4.1.0"
                "0cqckp4cpf68mxyc2zgnazj8klv0z395nsgbafa61cjgsyyan9gg"))

(define rust-objc2-foundation-0.2.2
  (crate-source "objc2-foundation" "0.2.2"
                "1a6mi77jsig7950vmx9ydvsxaighzdiglk5d229k569pvajkirhf"))

(define rust-objc2-foundation-0.3.2
  (crate-source "objc2-foundation" "0.3.2"
                "0wijkxzzvw2xkzssds3fj8279cbykz2rz9agxf6qh7y2agpsvq73"))

(define rust-objc2-io-kit-0.3.2
  (crate-source "objc2-io-kit" "0.3.2"
                "05dvfcf97w39daaj5qsbfc399lw9hbx3s4h9nwgxrmlpjnizpyik"))

(define rust-objc2-io-surface-0.3.2
  (crate-source "objc2-io-surface" "0.3.2"
                "07fqx4fmwydf2arrc4xs4awv7zyzzxh60fyqdfmrpm9n148qh1qq"))

(define rust-objc2-link-presentation-0.2.2
  (crate-source "objc2-link-presentation" "0.2.2"
                "160k4qh00yrx57dabn3hzas4r98kmk9bc0qsy1jvwday3irax8d1"))

(define rust-objc2-metal-0.2.2
  (crate-source "objc2-metal" "0.2.2"
                "1mmdga66qpxrcfq3gxxhysfx3zg1hpx4z886liv3j0pnfq9bl36x"))

(define rust-objc2-open-directory-0.3.2
  (crate-source "objc2-open-directory" "0.3.2"
                "0vb77yig142s54vrhlcq98ykv8qm82x2n1yzzqfj1xgd4z9bx0mv"))

(define rust-objc2-quartz-core-0.2.2
  (crate-source "objc2-quartz-core" "0.2.2"
                "0ynw8819c36l11rim8n0yzk0fskbzrgaqayscyqi8swhzxxywaz4"))

(define rust-objc2-symbols-0.2.2
  (crate-source "objc2-symbols" "0.2.2"
                "1p04hjkxan18g2b7h9n2n8xxsvazapv2h6mfmmdk06zc7pz4ws0a"))

(define rust-objc2-system-configuration-0.3.2
  (crate-source "objc2-system-configuration" "0.3.2"
                "15m39m325yhkjpcagcygbv3qx19vr4ym4kdqramwqm6src8vs5kj"))

(define rust-objc2-ui-kit-0.2.2
  (crate-source "objc2-ui-kit" "0.2.2"
                "0vrb5r8z658l8c19bx78qks8c5hg956544yirf8npk90idwldfxq"))

(define rust-objc2-ui-kit-0.3.2
  (crate-source "objc2-ui-kit" "0.3.2"
                "08mbgqg8pffclyxpz2lr8r1fv8wn2i4m1k6bk1s5fvy06f766zfq"))

(define rust-objc2-uniform-type-identifiers-0.2.2
  (crate-source "objc2-uniform-type-identifiers" "0.2.2"
                "1ziv4wkbxcaw015ypg0q49ycl7m14l3x56mpq2k1rznv92bmzyj4"))

(define rust-objc2-user-notifications-0.2.2
  (crate-source "objc2-user-notifications" "0.2.2"
                "1cscv2w3vxzaslz101ddv0z9ycrrs4ayikk4my4qd3im8bvcpkvn"))

(define rust-object-0.37.3
  (crate-source "object" "0.37.3"
                "1zikiy9xhk6lfx1dn2gn2pxbnfpmlkn0byd7ib1n720x0cgj0xpz"))

(define rust-object-0.40.0
  (crate-source "object" "0.40.0"
                "170br99f2pl58gaadjmpxbmpwj3zi5jjvq3nc4wx9l5rc41rl8nx"))

(define rust-oid-registry-0.8.1
  (crate-source "oid-registry" "0.8.1"
                "1dxm6qkkkk4dq3ln1v83d80k8bvicm6mspsxrj3n06yy7pzhrx0j"))

(define rust-once-cell-1.21.4
  (crate-source "once_cell" "1.21.4"
                "0l1v676wf71kjg2khch4dphwh1jp3291ffiymr2mvy1kxd5kwz4z"))

(define rust-once-cell-polyfill-1.70.2
  (crate-source "once_cell_polyfill" "1.70.2"
                "1zmla628f0sk3fhjdjqzgxhalr2xrfna958s632z65bjsfv8ljrq"))

(define rust-oneshot-0.1.13
  (crate-source "oneshot" "0.1.13"
                "01x1rp6s5hxx87n2pc5101lxgdrj0gnxj45zss2qb8li4m6cm6r6"))

(define rust-oorandom-11.1.5
  (crate-source "oorandom" "11.1.5"
                "07mlf13z453fq01qff38big1lh83j8l6aaglf63ksqzzqxc0yyfn"))

(define rust-opaque-debug-0.3.1
  (crate-source "opaque-debug" "0.3.1"
                "10b3w0kydz5jf1ydyli5nv10gdfp97xh79bgz327d273bs46b3f0"))

(define rust-open-5.4.0
  (crate-source "open" "5.4.0"
                "1m8ya7x1yf8lm9j8acwv6nf4vp8fc9c5dx7yfa52pmcmwxcx1cx0"))

(define rust-openssl-0.10.80
  (crate-source "openssl" "0.10.80"
                "0ryrcbdd7hq0ydvassn4cr02agii1l54yd6sali7chkci2ma4px4"))

(define rust-openssl-0.10.81
  (crate-source "openssl" "0.10.81"
                "0ibsv2ppsjrp62jqyzprhay9vczk1bw9xvdr3h4h7fxsy0kkm0kp"))

(define rust-openssl-0.10.82
  (crate-source "openssl" "0.10.82"
                "18is34plw86lmkn6njxpd7mrvya2dmdkcv7yxfkxqsm5jhg13s2d"))

(define rust-openssl-macros-0.1.1
  (crate-source "openssl-macros" "0.1.1"
                "173xxvfc63rr5ybwqwylsir0vq6xsj4kxiv4hmg4c3vscdmncj59"))

(define rust-openssl-probe-0.1.6
  (crate-source "openssl-probe" "0.1.6"
                "0bl52x55laalqb707k009h8kfawliwp992rlsvkzy49n47p2fpnh"))

(define rust-openssl-probe-0.2.1
  (crate-source "openssl-probe" "0.2.1"
                "1gpwpb7smfhkscwvbri8xzbab39wcnby1jgz1s49vf1aqgsdx1vw"))

(define rust-openssl-probe-0.2.2
  (crate-source "openssl-probe" "0.2.2"
                "1c90103d6q2qqf2ihgd9dxhczi8kk97bg52fnzb2y4sl2x0nn0vy"))

(define rust-openssl-src-300.6.0+3.6.2
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "openssl-src" "300.6.0+3.6.2"
                "1x7gmf9z034ad608z7yhqi87936g6fm7mza7j448z32a7bywps58"))

(define rust-openssl-src-300.6.1+3.6.3
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "openssl-src" "300.6.1+3.6.3"
                "0iiqpjxf4g3mg3ggprrqw6lx65073966q0la1wfcwq9vzfwqzss6"))

(define rust-openssl-sys-0.9.116
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "openssl-sys" "0.9.116"
                "1i0qcgsimh8qkfgrglmzz2kq3jk2d5575rz5jvqabka0f7f252pj"))

(define rust-openssl-sys-0.9.117
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "openssl-sys" "0.9.117"
                "159nf6jsqnmsynkh6gjzx088q1ifll7v88sss8qdk363n9mpwzml"))

(define rust-openssl-sys-0.9.118
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "openssl-sys" "0.9.118"
                "1bk07k72zm9116z3bw80sxw3fy4z7v5mblr9r3hzbflyxkb17i0r"))

(define rust-option-ext-0.2.0
  (crate-source "option-ext" "0.2.0"
                "0zbf7cx8ib99frnlanpyikm1bx8qn8x602sw1n7bg6p9x94lyx04"))

(define rust-orbclient-0.3.55
  (crate-source "orbclient" "0.3.55"
                "0iqps9qnyyhzbmb321r90dr8ql7jqbpm13bnf7in16pa4vskkwsx"))

(define rust-ordered-float-4.6.0
  (crate-source "ordered-float" "4.6.0"
                "0ldrcgilsiijd141vw51fbkziqmh5fpllil3ydhirjm67wdixdvv"))

(define rust-ordered-stream-0.2.0
  (crate-source "ordered-stream" "0.2.0"
                "0l0xxp697q7wiix1gnfn66xsss7fdhfivl2k7bvpjs4i3lgb18ls"))

(define rust-ordered-stream-0.2.1
  (crate-source "ordered-stream" "0.2.1"
                "07y4m01pqpx7m7jbnni4jdmqrby1731kn7cl7ib71lvbmd5k89vy"))

(define rust-os-pipe-1.2.4
  (crate-source "os_pipe" "1.2.4"
                "1jgic3fnkqcdk2dv22zwqa8xirnvg51chyysjv8xyichkk2m38sl"))

(define rust-ouroboros-0.18.5
  (crate-source "ouroboros" "0.18.5"
                "0ndy8hvp24gs7yxw9wj81hs5rb36wxmpw4i38ylrfjy4p46ha3qy"))

(define rust-ouroboros-macro-0.18.5
  (crate-source "ouroboros_macro" "0.18.5"
                "1l343ss6hlh0abbwjk6zah6mdlyhh1v1imflv3v86c6lsfyjhw1w"))

(define rust-owo-colors-4.3.0
  (crate-source "owo-colors" "4.3.0"
                "0kgrf4r9vcczhw5r30nkcl6abm99l0ay8dr2fxl0ymvbkcxq04fj"))

(define rust-owo-colors-4.4.2
  (crate-source "owo-colors" "4.4.2"
                "05qijxzp9nmvfvxjv13z3ba7122ys8px3v3p6h4pk6skbrhiv5c7"))

(define rust-p256-0.13.2
  (crate-source "p256" "0.13.2"
                "0jyd3c3k239ybs59ixpnl7dqkmm072fr1js8kh7ldx58bzc3m1n9"))

(define rust-page-size-0.6.0
  (crate-source "page_size" "0.6.0"
                "1nj0rrwpvagagssljbm29ww1iyrrg15p1q4sk70r2cfi9qcv5m9h"))

(define rust-pango-0.22.8
  (crate-source "pango" "0.22.8"
                "0v1ix8skv2c53p17rlixrw1s055sp96k9xa6n07mvbg21n6hv02x"))

(define rust-pango-sys-0.22.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "pango-sys" "0.22.0"
                "1mnm14vf7xcrag51qjfqy400kh3rqs1rgi897vqfs3x91ji13ldv"))

(define rust-parking-2.2.1
  (crate-source "parking" "2.2.1"
                "1fnfgmzkfpjd69v4j9x737b1k8pnn054bvzcn5dm3pkgq595d3gk"))

(define rust-parking-lot-0.11.2
  (crate-source "parking_lot" "0.11.2"
                "16gzf41bxmm10x82bla8d6wfppy9ym3fxsmdjyvn61m66s0bf5vx"))

(define rust-parking-lot-0.12.5
  (crate-source "parking_lot" "0.12.5"
                "06jsqh9aqmc94j2rlm8gpccilqm6bskbd67zf6ypfc0f4m9p91ck"))

(define rust-parking-lot-core-0.8.6
  (crate-source "parking_lot_core" "0.8.6"
                "1p2nfcbr0b9lm9rglgm28k6mwyjwgm4knipsmqbgqaxdy3kcz8k0"))

(define rust-parking-lot-core-0.9.12
  (crate-source "parking_lot_core" "0.9.12"
                "1hb4rggy70fwa1w9nb0svbyflzdc69h047482v2z3sx2hmcnh896"))

(define rust-paste-1.0.15
  (crate-source "paste" "1.0.15"
                "02pxffpdqkapy292harq6asfjvadgp1s005fip9ljfsn9fvxgh2p"))

(define rust-pastey-0.1.1
  (crate-source "pastey" "0.1.1"
                "1v389jkifv757903flrrps67dvc6q6giwlyx3xi33hcfjmgjxyrm"))

(define rust-path-absolutize-3.1.1
  (crate-source "path-absolutize" "3.1.1"
                "1xc36c5lz187wy452qph3lrr41x8ffgxk1clj2s9b8czwwgkibz4"))

(define rust-path-dedot-3.1.1
  (crate-source "path-dedot" "3.1.1"
                "15wkx8q3vra34fslzlg1lkq7liyxwqrpbxiz44a28wa7w3bhmfh7"))

(define rust-pathdiff-0.2.3
  (crate-source "pathdiff" "0.2.3"
                "1lrqp4ip05df8dzldq6gb2c1sq2gs54gly8lcnv3rhav1qhwx56z"))

(define rust-pbkdf2-0.13.0
  (crate-source "pbkdf2" "0.13.0"
                "0a867f3jikfwjfni9fhmrjhdb7qcjzjd917lk96m5gy5p3784b8i"))

(define rust-pem-4.0.1
  (crate-source "pem" "4.0.1"
                "0q1mn3mfg4m0dkxm4wni9iwdkw7pv2gghhbnrprj54l79a8zfqi5"))

(define rust-pem-rfc7468-0.7.0
  (crate-source "pem-rfc7468" "0.7.0"
                "04l4852scl4zdva31c1z6jafbak0ni5pi0j38ml108zwzjdrrcw8"))

(define rust-peniko-0.6.1
  (crate-source "peniko" "0.6.1"
                "19nchgi51gv10di1ppsivzscbp3irnkc0v8hvf5rjbhd6scq5743"))

(define rust-percent-encoding-2.3.2
  (crate-source "percent-encoding" "2.3.2"
                "083jv1ai930azvawz2khv7w73xh8mnylk7i578cifndjn5y64kwv"))

(define rust-petgraph-0.8.3
  (crate-source "petgraph" "0.8.3"
                "0mblnaqbx1y20h5y7pz6y11hk9jjk6k87lsmn7jxaq3hm67ba0c7"))

(define rust-pgvector-0.4.2
  (crate-source "pgvector" "0.4.2"
                "10dl52a3w1gjnn6v15vc5jbj15pjm43bh8x4jrh92951p6jwnwrn"))

(define rust-pin-project-1.1.13
  (crate-source "pin-project" "1.1.13"
                "09091qp946lpmjz4yp0xil1r5v4hgc91fi19dg5csayhdqrv4ri4"))

(define rust-pin-project-1.2.0
  (crate-source "pin-project" "1.2.0"
                "1jac2z46kb5yng2f968w3z7b2y7n0dyawv8accid9fq88wzi5hm6"))

(define rust-pin-project-internal-1.1.13
  (crate-source "pin-project-internal" "1.1.13"
                "12rzlh07i1sdgrvzj6wgkka5bjqyvbfsl8knq6qi7g16m7q9aqy9"))

(define rust-pin-project-internal-1.2.0
  (crate-source "pin-project-internal" "1.2.0"
                "0mkpz2ilap8nl4kblixc9a03rwbmn87vca5k9gjc2i7rdpyki29m"))

(define rust-pin-project-lite-0.2.17
  (crate-source "pin-project-lite" "0.2.17"
                "1kfmwvs271si96zay4mm8887v5khw0c27jc9srw1a75ykvgj54x8"))

(define rust-pin-project-lite-0.2.18
  (crate-source "pin-project-lite" "0.2.18"
                "0li7lxjqidvbksliq1jc7vl5izypdkcr0fsms1gncbam35bh2f69"))

(define rust-pin-project-lite-0.2.19
  (crate-source "pin-project-lite" "0.2.19"
                "1zhg936sbx39c5mxhs1y9b2xdg3wd2bfxmzzyb9and0v0bawh87i"))

(define rust-pin-utils-0.1.1
  (crate-source "pin-utils" "0.1.1"
                "04x1i74a3dsihlfxigzlv4ywyqq31fv34a18573laqx27p3ydghk"))

(define rust-piper-0.2.5
  (crate-source "piper" "0.2.5"
                "1hd3j94mw5dwc457gs9ssb2r5b9iipywndf5srqx7pj38jd4fdf8"))

(define rust-pipewire-0.10.0
  (crate-source "pipewire" "0.10.0"
                "0f2zd3b4zwrkan90nlaxpmv7j9y43ly2k3ivcg64rmralnlap1c5"))

(define rust-pipewire-sys-0.10.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "pipewire-sys" "0.10.0"
                "1p3af1addl3c4hdr9skr5hvs5dw6ylkkqxr50gk271slbcj9y27j"))

(define rust-pkcs8-0.10.2
  (crate-source "pkcs8" "0.10.2"
                "1dx7w21gvn07azszgqd3ryjhyphsrjrmq5mmz1fbxkj5g0vv4l7r"))

(define rust-pkg-config-0.3.33
  (crate-source "pkg-config" "0.3.33"
                "17jnqmcbxsnwhg9gjf0nh6dj5k0x3hgwi3mb9krjnmfa9v435w8r"))

(define rust-pkg-config-0.3.34
  (crate-source "pkg-config" "0.3.34"
                "0j05h08nzg0q8rf6lzw7nry0b7kn7x97vc9n4hwrl52fqzxn9d7n"))

(define rust-plain-0.2.3
  (crate-source "plain" "0.2.3"
                "19n1xbxb4wa7w891268bzf6cbwq4qvdb86bik1z129qb0xnnnndl"))

(define rust-plotters-0.3.7
  (crate-source "plotters" "0.3.7"
                "0ixpy9svpmr2rkzkxvvdpysjjky4gw104d73n7pi2jbs7m06zsss"))

(define rust-plotters-backend-0.3.7
  (crate-source "plotters-backend" "0.3.7"
                "0ahpliim4hrrf7d4ispc2hwr7rzkn6d6nf7lyyrid2lm28yf2hnz"))

(define rust-plotters-svg-0.3.7
  (crate-source "plotters-svg" "0.3.7"
                "0w56sxaa2crpasa1zj0bhxzihlapqfkncggavyngg0w86anf5fji"))

(define rust-pluralizer-0.5.0
  (crate-source "pluralizer" "0.5.0"
                "1glcfznfyc730fsmj9wrkcp4xsbhm13ph51rdz0zd880591vlgjb"))

(define rust-png-0.18.1
  (crate-source "png" "0.18.1"
                "0qca282xp8a6d7mikxrwji3f52mjn4vnqxz2v9iz5adj665rnxk0"))

(define rust-polling-3.11.0
  (crate-source "polling" "3.11.0"
                "0622qfbxi3gb0ly2c99n3xawp878fkrd1sl83hjdhisx11cly3jx"))

(define rust-polling-3.12.0
  (crate-source "polling" "3.12.0"
                "1fv52hs21vbc3dwnnjww3mkh0qldrbhg7fjdx048jzsnp20qdxky"))

(define rust-poly1305-0.8.0
  (crate-source "poly1305" "0.8.0"
                "1grs77skh7d8vi61ji44i8gpzs3r9x7vay50i6cg8baxfa8bsnc1"))

(define rust-polycool-0.4.0
  (crate-source "polycool" "0.4.0"
                "19m52bzlr779l2ci8vpqp9qxyrlfaq4h5m5cbkvxanpb17f6snah"))

(define rust-polyval-0.6.2
  (crate-source "polyval" "0.6.2"
                "09gs56vm36ls6pyxgh06gw2875z2x77r8b2km8q28fql0q6yc7wx"))

(define rust-portable-atomic-1.13.1
  (crate-source "portable-atomic" "1.13.1"
                "0j8vlar3n5acyigq8q6f4wjx3k3s5yz0rlpqrv76j73gi5qr8fn3"))

(define rust-portable-atomic-1.15.0
  (crate-source "portable-atomic" "1.15.0"
                "11csag858ndk5w4yz17h91vy53ynh67r2903gwwdn2cnilzbdj05"))

(define rust-portable-atomic-util-0.2.7
  (crate-source "portable-atomic-util" "0.2.7"
                "0616j0fhy6y71hyxg3n86f6hng0fmsc269s3wp4gl8ww4p8hd8f2"))

(define rust-portable-atomic-util-0.2.8
  (crate-source "portable-atomic-util" "0.2.8"
                "059729m166s1ccvqfyj6lv0wz5kr4qh6yb2gphf3mk5yyfvkxaqh"))

(define rust-postcard-1.1.3
  (crate-source "postcard" "1.1.3"
                "094srff139n7m8g5ssq36ag6s29ikf7fgpz660x2hkj5vnsw6r37"))

(define rust-potential-utf-0.1.5
  (crate-source "potential_utf" "0.1.5"
                "0r0518fr32xbkgzqap509s3r60cr0iancsg9j1jgf37cyz7b20q1"))

(define rust-potential-utf-0.1.6
  (crate-source "potential_utf" "0.1.6"
                "0qbndl2fpphq7mph41m11vaixs05xrh1s451wxlgap4fdnybjgnq"))

(define rust-powerfmt-0.2.0
  (crate-source "powerfmt" "0.2.0"
                "14ckj2xdpkhv3h6l5sdmb9f1d57z8hbfpdldjc2vl5givq2y77j3"))

(define rust-powerfmt-0.2.1
  (crate-source "powerfmt" "0.2.1"
                "0n293rvnpisjmxdqhq6zmrvcdql7j1c4zrcy5053vrv5x6wr8qsa"))

(define rust-ppv-lite86-0.2.21
  (crate-source "ppv-lite86" "0.2.21"
                "1abxx6qz5qnd43br1dd9b2savpihzjza8gb4fbzdql1gxp2f7sl5"))

(define rust-predicates-3.1.4
  (crate-source "predicates" "3.1.4"
                "1ziwwshyl5d7yf9anyb8ldamqrx0kv1w3mhdnzkpx8i85y9z5a5d"))

(define rust-predicates-core-1.0.10
  (crate-source "predicates-core" "1.0.10"
                "0i6ia05imr1fsppc1z2lg0g2kpalz7crmlx0n4ql0sqnyd38glya"))

(define rust-predicates-tree-1.0.13
  (crate-source "predicates-tree" "1.0.13"
                "1wp2farzvl4aarpa3sdq59bd1rk0zzqrszj6n0fi7j1rgf21ppnh"))

(define rust-pretty-assertions-1.4.1
  (crate-source "pretty_assertions" "1.4.1"
                "0v8iq35ca4rw3rza5is3wjxwsf88303ivys07anc5yviybi31q9s"))

(define rust-prettyplease-0.2.37
  (crate-source "prettyplease" "0.2.37"
                "0azn11i1kh0byabhsgab6kqs74zyrg69xkirzgqyhz6xmjnsi727"))

(define rust-primeorder-0.13.6
  (crate-source "primeorder" "0.13.6"
                "1rp16710mxksagcjnxqjjq9r9wf5vf72fs8wxffnvhb6i6hiqgim"))

(define rust-proc-macro-crate-3.5.0
  (crate-source "proc-macro-crate" "3.5.0"
                "0kv1g1d1zjwxlgcaba2qlshzyy32j03xic8rskqlcr5mnblsfyz6"))

(define rust-proc-macro2-1.0.106
  (crate-source "proc-macro2" "1.0.106"
                "0d09nczyaj67x4ihqr5p7gxbkz38gxhk4asc0k8q23g9n85hzl4g"))

(define rust-proc-macro2-1.0.107
  (crate-source "proc-macro2" "1.0.107"
                "1nb6ly8kp65f724kj73ippc7lvydss24sm2vagk6qpklpg4pwplq"))

(define rust-proc-macro2-diagnostics-0.10.1
  (crate-source "proc-macro2-diagnostics" "0.10.1"
                "1j48ipc80pykvhx6yhndfa774s58ax1h6sm6mlhf09ls76f6l1mg"))

(define rust-profiling-1.0.18
  (crate-source "profiling" "1.0.18"
                "1xdwlvxlgy99nn1dra7arzinkc8lbqljvcwpq70m7g16lda5wn9x"))

(define rust-profiling-procmacros-1.0.18
  (crate-source "profiling-procmacros" "1.0.18"
                "1jxvqff6j1z7ph3qghw2xhv18z7pf6cs6cja6fwscjwsdfis9224"))

(define rust-prost-0.14.3
  (crate-source "prost" "0.14.3"
                "0s057z9nzggzy7x4bbsiar852hg7zb81f4z4phcdb0ig99971snj"))

(define rust-prost-derive-0.14.3
  (crate-source "prost-derive" "0.14.3"
                "02zvva6kb0pfvlyc4nac6gd37ncjrs8jq5scxcq4nbqkc8wh5ii7"))

(define rust-prost-types-0.14.3
  (crate-source "prost-types" "0.14.3"
                "1mrxrciryfgi6a0vmrgyj3g27r9hdhlgwkq71cgv3icbvg5w94c9"))

(define rust-ptr-meta-0.1.4
  (crate-source "ptr_meta" "0.1.4"
                "1wd4wy0wxrcays4f1gy8gwcmxg7mskmivcv40p0hidh6xbvwqf07"))

(define rust-ptr-meta-derive-0.1.4
  (crate-source "ptr_meta_derive" "0.1.4"
                "1b69cav9wn67cixshizii0q5mlbl0lihx706vcrzm259zkdlbf0n"))

(define rust-pulldown-cmark-0.9.6
  (crate-source "pulldown-cmark" "0.9.6"
                "0av876a31qvqhy7gzdg134zn4s10smlyi744mz9vrllkf906n82p"))

(define rust-pulp-0.22.3
  (crate-source "pulp" "0.22.3"
                "0sj9294yb8yr6z7vdlx467cfs4vvcwnygj0p8wpfqhlnk1ds8sh4"))

(define rust-pulp-wasm-simd-flag-0.1.1
  (crate-source "pulp-wasm-simd-flag" "0.1.1"
                "0h67yf9psibw4768lihrcidsdfqiqnhrrrblbaa64fcwggh713qx"))

(define rust-pxfm-0.1.30
  (crate-source "pxfm" "0.1.30"
                "1slrnbxd0nc96sny6x50ss1sm9ci0gig0fp1w8mw0pkgm5prapfm"))

(define rust-pxfm-0.2.2
  (crate-source "pxfm" "0.2.2"
                "0kymd9dzdmzyd2a9wnn58brjs2fn89dk1lazd5f3dzj3aqbhfllx"))

(define rust-qoi-0.4.1
  (crate-source "qoi" "0.4.1"
                "00c0wkb112annn2wl72ixyd78mf56p4lxkhlmsggx65l3v3n8vbz"))

(define rust-quick-error-2.0.1
  (crate-source "quick-error" "2.0.1"
                "18z6r2rcjvvf8cn92xjhm2qc3jpd1ljvcbf12zv0k9p565gmb4x9"))

(define rust-quick-xml-0.41.0
  (crate-source "quick-xml" "0.41.0"
                "1h9y8zry34r3mxfd5vqfj50vvvzvri4kzbx5d657jkqjalg4aq76"))

(define rust-quinn-0.11.12
  (crate-source "quinn" "0.11.12"
                "04cxgnriz43bzhicvvjjj0sjv8l7rbdrrx9ywfkmbhl5j4zf4la0"))

(define rust-quinn-0.11.9
  (crate-source "quinn" "0.11.9"
                "086gzj666dr3slmlynkvxlndy28hahgl361d6bf93hk3i6ahmqmr"))

(define rust-quinn-proto-0.11.14
  (crate-source "quinn-proto" "0.11.14"
                "1660jkxhzi1pnywzs13ifczwrlv6ds9qds111vsnxjciqpz44js3"))

(define rust-quinn-proto-0.11.19
  (crate-source "quinn-proto" "0.11.19"
                "1gpg5d36v8wrm1hjrrz8jfcyflcnv8lva2sxl4wh8kzyap50qx8f"))

(define rust-quinn-udp-0.5.14
  (crate-source "quinn-udp" "0.5.14"
                "1gacawr17a2zkyri0r3m0lc9spzmxbq1by3ilyb8v2mdvjhcdpmd"))

(define rust-quinn-udp-0.5.16
  (crate-source "quinn-udp" "0.5.16"
                "05phk0ragk1655pxkbfvjxxb5i5b1i4nbjjnvgsdqfc6y5yr0rmg"))

(define rust-quote-1.0.45
  (crate-source "quote" "1.0.45"
                "095rb5rg7pbnwdp6v8w5jw93wndwyijgci1b5lw8j1h5cscn3wj1"))

(define rust-quote-1.0.47
  (crate-source "quote" "1.0.47"
                "00ch0yyzvv6s671ik0kcsbw8nigdaj2g3fr61kcahwx48aqlvgqz"))

(define rust-quoted-printable-0.5.2
  (crate-source "quoted_printable" "0.5.2"
                "0wm9xr8qajngy0lvsf00hy51s6x53w73qzpb0yj2l4lscn2hb3j7"))

(define rust-r-efi-5.3.0
  (crate-source "r-efi" "5.3.0"
                "03sbfm3g7myvzyylff6qaxk4z6fy76yv860yy66jiswc2m6b7kb9"))

(define rust-r-efi-6.0.0
  (crate-source "r-efi" "6.0.0"
                "1gyrl2k5fyzj9k7kchg2n296z5881lg7070msabid09asp3wkp7q"))

(define rust-r-efi-7.2.0
  (crate-source "r-efi" "7.2.0"
                "1i3if0m28dp9i3y941qkiprhxbvqj5y7h65sd71kcsg94xxxwplq"))

(define rust-r2d2-0.8.10
  (crate-source "r2d2" "0.8.10"
                "14qw32y4m564xb1f5ya8ii7dwqyknvk8bsx2r0lljlmn7zxqbpji"))

(define rust-r2d2-sqlite-0.31.0
  (crate-source "r2d2_sqlite" "0.31.0"
                "030v27fk8h6iyjx2ivynl2ya8vcqlm99ydxdlgp9f5w9vj1pwhb3"))

(define rust-radium-0.7.0
  (crate-source "radium" "0.7.0"
                "02cxfi3ky3c4yhyqx9axqwhyaca804ws46nn4gc1imbk94nzycyw"))

(define rust-rand-0.10.1
  (crate-source "rand" "0.10.1"
                "01r22vdpw6z69jzy6khnyr0ljq9im337h4j0mkyz26lnqyyfis6j"))

(define rust-rand-0.10.2
  (crate-source "rand" "0.10.2"
                "105yqkdzqbgggd3r1yjm9jg0zvibfdsmxylvxxkmblwc0lxgmxf7"))

(define rust-rand-0.10.5
  (crate-source "rand" "0.10.5"
                "1mwp4smjw8j1pznn36aafghybqn5d8k6d8a72qvjyml9b94rxhy3"))

(define rust-rand-0.8.6
  (crate-source "rand" "0.8.6"
                "12kd4rljn86m00rcaz4c1rcya4mb4gk5ig6i8xq00a8wjgxfr82w"))

(define rust-rand-0.8.7
  (crate-source "rand" "0.8.7"
                "06iaf16fr0z8zly7anmn8ky0p80xnx9yv0gdcm30fwn9vqmigxi2"))

(define rust-rand-0.8.8
  (crate-source "rand" "0.8.8"
                "0k3d9psya5icpiylff1w1wjbnc3q4pb1953n1iw7gbr61ggcfn70"))

(define rust-rand-0.9.4
  (crate-source "rand" "0.9.4"
                "1sknbxgs6nfg0nxdd7689lwbyr2i4vaswchrv4b34z8vpc3azia4"))

(define rust-rand-0.9.5
  (crate-source "rand" "0.9.5"
                "0hbvllk8g28mqjld6hqmckk69w296qpzg95whm3didsyg46ivvxr"))

(define rust-rand-chacha-0.3.1
  (crate-source "rand_chacha" "0.3.1"
                "123x2adin558xbhvqb8w4f6syjsdkmqff8cxwhmjacpsl1ihmhg6"))

(define rust-rand-chacha-0.9.0
  (crate-source "rand_chacha" "0.9.0"
                "1jr5ygix7r60pz0s1cv3ms1f6pd1i9pcdmnxzzhjc3zn3mgjn0nk"))

(define rust-rand-core-0.10.1
  (crate-source "rand_core" "0.10.1"
                "0s9wiacxrr100icl7i41308gcj85nlcclrc5jx1jd6p10dhigf33"))

(define rust-rand-core-0.6.4
  (crate-source "rand_core" "0.6.4"
                "0b4j2v4cb5krak1pv6kakv4sz6xcwbrmy2zckc32hsigbrwy82zc"))

(define rust-rand-core-0.9.5
  (crate-source "rand_core" "0.9.5"
                "0g6qc5r3f0hdmz9b11nripyp9qqrzb0xqk9piip8w8qlvqkcibvn"))

(define rust-rand-distr-0.5.1
  (crate-source "rand_distr" "0.5.1"
                "0qvlzxq4a2rvrf3wq0xq1bfw8iy9zqm6jlmbywqzld6g1paib1ka"))

(define rust-rand-pcg-0.10.3
  (crate-source "rand_pcg" "0.10.3"
                "1psj03xmmg8qv87dxy1f0bkcyg19c6r4p659mrljqihl3qm8i5gb"))

(define rust-rav1e-0.8.1
  (crate-source "rav1e" "0.8.1"
                "0axk3ji3jmlr81svmsy5zvj8shmhpp8lz5nyghkq752xx1bdvdj3"))

(define rust-ravif-0.13.0
  (crate-source "ravif" "0.13.0"
                "0ifcpczxf6kcsqlky08vbjrvw9yd1m9mfszywxdhy6wpglci08z5"))

(define rust-raw-cpuid-11.6.0
  (crate-source "raw-cpuid" "11.6.0"
                "11j1lmrjqqnc43bxkrz0xai1g9piw3z9aap53qsj8cnpb7fd1329"))

(define rust-raw-window-handle-0.6.2
  (crate-source "raw-window-handle" "0.6.2"
                "0ff5c648hncwx7hm2a8fqgqlbvbl4xawb6v3xxv9wkpjyrr5arr0"))

(define rust-rayon-1.12.0
  (crate-source "rayon" "1.12.0"
                "0vcj63xgnk72c30vdrak7dhl53snnaqv9x2faf1d94hzg1kb2fgv"))

(define rust-rayon-core-1.13.0
  (crate-source "rayon-core" "1.13.0"
                "14dbr0sq83a6lf1rfjq5xdpk5r6zgzvmzs5j6110vlv2007qpq92"))

(define rust-rcgen-0.14.12
  (crate-source "rcgen" "0.14.12"
                "0kkjivdbygj54jj5h79q3nfq3v0k5ar2z9lqyx19paaglb148g2q"))

(define rust-read-fonts-0.46.0
  (crate-source "read-fonts" "0.46.0"
                "0c5kh4p62q7qh6hgapv94kiv7f8551wjk5zsag1s4g7zx7zlzamx"))

(define rust-reborrow-0.5.5
  (crate-source "reborrow" "0.5.5"
                "0c14ccj3fdf47a1ya21bkxqv7s2hxrcfhaw98aqd6jqg029i2983"))

(define rust-redox-syscall-0.2.16
  (crate-source "redox_syscall" "0.2.16"
                "16jicm96kjyzm802cxdd1k9jmcph0db1a4lhslcnhjsvhp0mhnpv"))

(define rust-redox-syscall-0.4.1
  (crate-source "redox_syscall" "0.4.1"
                "1aiifyz5dnybfvkk4cdab9p2kmphag1yad6iknc7aszlxxldf8j7"))

(define rust-redox-syscall-0.5.18
  (crate-source "redox_syscall" "0.5.18"
                "0b9n38zsxylql36vybw18if68yc9jczxmbyzdwyhb9sifmag4azd"))

(define rust-redox-syscall-0.9.5
  (crate-source "redox_syscall" "0.9.5"
                "1zb8g34sfgrbvja7lgay2isggkj461qf86mdchawn7ml8mc8f32q"))

(define rust-redox-users-0.4.6
  (crate-source "redox_users" "0.4.6"
                "0hya2cxx6hxmjfxzv9n8rjl5igpychav7zfi1f81pz6i4krry05s"))

(define rust-redox-users-0.5.2
  (crate-source "redox_users" "0.5.2"
                "1b17q7gf7w8b1vvl53bxna24xl983yn7bd00gfbii74bcg30irm4"))

(define rust-redox-users-0.5.3
  (crate-source "redox_users" "0.5.3"
                "1h4g0g0zlyvqf40kf420812bcw5g9gqvjrqc9cly2yhszz06bp30"))

(define rust-ref-cast-1.0.25
  (crate-source "ref-cast" "1.0.25"
                "0zdzc34qjva9xxgs889z5iz787g81hznk12zbk4g2xkgwq530m7k"))

(define rust-ref-cast-1.0.27
  (crate-source "ref-cast" "1.0.27"
                "1hv5sf0j7b65gz2g57c3wp0fzr5r3807dywf6fap455lwjs0yi3y"))

(define rust-ref-cast-impl-1.0.25
  (crate-source "ref-cast-impl" "1.0.25"
                "1nkhn1fklmn342z5c4mzfzlxddv3x8yhxwwk02cj06djvh36065p"))

(define rust-ref-cast-impl-1.0.27
  (crate-source "ref-cast-impl" "1.0.27"
                "0fnzgkvddgl9xs3884x5ypi9rd0dgc1p5vd1k4b74lw49ybdiv4j"))

(define rust-regex-1.12.3
  (crate-source "regex" "1.12.3"
                "0xp2q0x7ybmpa5zlgaz00p8zswcirj9h8nry3rxxsdwi9fhm81z1"))

(define rust-regex-1.13.1
  (crate-source "regex" "1.13.1"
                "1391a0a4100ik8cp7l577p3ip3haqq03rd9c5vdr7vcfdixj687h"))

(define rust-regex-1.13.2
  (crate-source "regex" "1.13.2"
                "0mq8jm4w2by1xsxwh8s04xqqyamzj4bn0khvm99yf4lccc7ay1wq"))

(define rust-regex-automata-0.4.14
  (crate-source "regex-automata" "0.4.14"
                "13xf7hhn4qmgfh784llcp2kzrvljd13lb2b1ca0mwnf15w9d87bf"))

(define rust-regex-automata-0.4.16
  (crate-source "regex-automata" "0.4.16"
                "1b8ihxq99g3hr8mr37bvhib4bfn8rlmpmp0wjg2q1j50plvdpkwg"))

(define rust-regex-automata-0.4.19
  (crate-source "regex-automata" "0.4.19"
                "0n0i8kyv1lbpvb1i6a5x7mrybaml5q8p680s19m50mzlgpq0xmj1"))

(define rust-regex-syntax-0.8.10
  (crate-source "regex-syntax" "0.8.10"
                "02jx311ka0daxxc7v45ikzhcl3iydjbbb0mdrpc1xgg8v7c7v2fw"))

(define rust-regex-syntax-0.8.11
  (crate-source "regex-syntax" "0.8.11"
                "1m25h5q2wp976fb9gc3dsc9l99svcvd5cri8lncb51c46ydgzxnn"))

(define rust-regex-syntax-0.8.12
  (crate-source "regex-syntax" "0.8.12"
                "1xplhpgv7827jixdkhh17y899s8irsh5hwmrrb1y9898d9p080nr"))

(define rust-region-3.0.2
  (crate-source "region" "3.0.2"
                "19wrf7fg741jfnyz2314dv9m9hwssh816v27rpwsw2f07g8ypdp6"))

(define rust-relative-path-1.9.3
  (crate-source "relative-path" "1.9.3"
                "1limlh8fzwi21g0473fqzd6fln9iqkwvzp3816bxi31pkilz6fds"))

(define rust-rend-0.4.2
  (crate-source "rend" "0.4.2"
                "0z4rrkycva0lcw0hxq479h4amxj9syn5vq4vb2qid5v2ylj3izki"))

(define rust-renderdoc-sys-1.1.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "renderdoc-sys" "1.1.0"
                "0cj8zjs7k0gvchcx3jhpg8r9bbqy8b1hsgbz0flcq2ydn12hmcqr"))

(define rust-reqwest-0.12.28
  (crate-source "reqwest" "0.12.28"
                "0iqidijghgqbzl3bjg5hb4zmigwa4r612bgi0yiq0c90b6jkrpgd"))

(define rust-reqwest-0.13.4
  (crate-source "reqwest" "0.13.4"
                "1hy1plns9krbh3h1dy2sdjygsfkdcnxm6pbxdi0ya9b5vq8mi711"))

(define rust-resolve-path-0.1.0
  (crate-source "resolve-path" "0.1.0"
                "1dbvi31ffhwgiskhd2g6qnwb9236rgm9snz7y6vdm4mind0mw7ij"))

(define rust-rfc6979-0.4.0
  (crate-source "rfc6979" "0.4.0"
                "1chw95jgcfrysyzsq6a10b1j5qb7bagkx8h0wda4lv25in02mpgq"))

(define rust-rgb-0.8.53
  (crate-source "rgb" "0.8.53"
                "1i0c55whln68zs6f5qqrkbg1mzai0p3qk1mwkwzdgr9i3dw4pcs7"))

(define rust-ring-0.17.14
  (crate-source "ring" "0.17.14"
                "1dw32gv19ccq4hsx3ribhpdzri1vnrlcfqb2vj41xn4l49n9ws54"))

(define rust-ringbuffer-0.15.0
  (crate-source "ringbuffer" "0.15.0"
                "0lzd15aplym0rb037iv1h67gdssnvmqd2xn06ffgy1gjf67kdxix"))

(define rust-rkyv-0.7.46
  (crate-source "rkyv" "0.7.46"
                "18fngrp1kzsmkkl7asl25661cm7hi05kf8cmpjbdrw53h6fbz5r2"))

(define rust-rkyv-derive-0.7.46
  (crate-source "rkyv_derive" "0.7.46"
                "1x9q626kkppbnbrbbw09nyz2r56b3frhxny87a6h81ld9cnv9mw4"))

(define rust-rpassword-7.5.4
  (crate-source "rpassword" "7.5.4"
                "15n1fgzr5x17bwp5ydmrmr5gmn0bclww9clwvr9x1qs7byhid8rd"))

(define rust-rpassword-7.5.5
  (crate-source "rpassword" "7.5.5"
                "0r04pvgl73dvmd4jm44l7m58bqf6hls3szzi3zv8sqab63cwb8hz"))

(define rust-rstest-0.26.1
  (crate-source "rstest" "0.26.1"
                "0jcxhg9mxlr2p9an14algbcq6ax7r0sk1w1kbals5aiv0qy1k8zm"))

(define rust-rstest-macros-0.26.1
  (crate-source "rstest_macros" "0.26.1"
                "185v185wn2x3llp3nn1i7h44vi5ffnnsj8b1a32m2ygzy08m714w"))

(define rust-rstest-reuse-0.7.0
  (crate-source "rstest_reuse" "0.7.0"
                "057y4v1rh9br58n2m3xqvm8xyx8k96jpgibgls3sah78f93gpa5k"))

(define rust-rtoolbox-0.0.5
  (crate-source "rtoolbox" "0.0.5"
                "0i38yghd2ayhhnjbvl9lrp3m6gy7xbmdnxm2mcqifzp2q58yb82h"))

(define rust-rtoolbox-0.0.6
  (crate-source "rtoolbox" "0.0.6"
                "17c16l2h8c671rmh8wacbk628jggnv0bwppzwv8555s6l49gw7ls"))

(define rust-rusqlite-0.37.0
  (crate-source "rusqlite" "0.37.0"
                "0gqzwykyfaaddq5rg1jk0940wby6ifarnwp3fcakbq90ggjscp0n"))

(define rust-rust-decimal-1.42.0
  (crate-source "rust_decimal" "1.42.0"
                "15b9s1ll34n7ji45wcjbykwk8svv6yjjpw97mhdf40yrskihhl8c"))

(define rust-rust-decimal-1.43.0
  (crate-source "rust_decimal" "1.43.0"
                "0fnd56zidby90qy98ffkmx7rjcvng7ssdglz37f43b6wflp2flvn"))

(define rust-rustc-demangle-0.1.27
  (crate-source "rustc-demangle" "0.1.27"
                "17f0jl6lgsy8kwxdzxp3s2wmipvlpna03kkc4vkqr1gwv5lqh2xm"))

(define rust-rustc-demangle-0.1.28
  (crate-source "rustc-demangle" "0.1.28"
                "1sr083jamg89zcxmchia1pdn584smsy2r32kk9q30a5vm3zmcjxp"))

(define rust-rustc-hash-1.1.0
  (crate-source "rustc-hash" "1.1.0"
                "1qkc5khrmv5pqi5l5ca9p5nl5hs742cagrndhbrlk3dhlrx3zm08"))

(define rust-rustc-hash-2.1.2
  (crate-source "rustc-hash" "2.1.2"
                "1gjdc5bw9982cj176jvgz9rrqf9xvr1q1ddpzywf5qhs7yzhlc4l"))

(define rust-rustc-hash-2.1.3
  (crate-source "rustc-hash" "2.1.3"
                "0bbla578m87qmf3yr55q49l97gxn7z0ha1dwqlnvwwc58ad7y7kb"))

(define rust-rustc-hash-2.1.5
  (crate-source "rustc-hash" "2.1.5"
                "1gzzk2dqja2fvpbpraf7mfv11hrb95ilw2r2iq6hr0xmckzlpwra"))

(define rust-rustc-version-0.4.1
  (crate-source "rustc_version" "0.4.1"
                "14lvdsmr5si5qbqzrajgb6vfn69k0sfygrvfvr2mps26xwi3mjyg"))

(define rust-rusticata-macros-4.1.0
  (crate-source "rusticata-macros" "4.1.0"
                "0ch67lljmgl5pfrlb90bl5kkp2x6yby1qaxnpnd0p5g9xjkc9w7s"))

(define rust-rustix-0.38.44
  (crate-source "rustix" "0.38.44"
                "0m61v0h15lf5rrnbjhcb9306bgqrhskrqv7i1n0939dsw8dbrdgx"))

(define rust-rustix-1.1.4
  (crate-source "rustix" "1.1.4"
                "14511f9yjqh0ix07xjrjpllah3325774gfwi9zpq72sip5jlbzmn"))

(define rust-rustix-1.1.6
  (crate-source "rustix" "1.1.6"
                "1ajqv2zxmfms30hhvp5bdzpixn5xqnz7s871vpa56h99wm16grz5"))

(define rust-rustls-0.22.4
  (crate-source "rustls" "0.22.4"
                "0cl4q6w0x1cl5ldjsgbbiiqhkz6qg5vxl5dkn9wwsyxc44vzfkmz"))

(define rust-rustls-0.23.40
  (crate-source "rustls" "0.23.40"
                "12qnv3ag4wrw7aj8jng74kgrilpjm2b1rfcjaac8h691frccv1pg"))

(define rust-rustls-0.23.42
  (crate-source "rustls" "0.23.42"
                "0f619dq1izpl40glcqgfjbqzpmwg8g5iffjx4429sh4v06mzqm1w"))

(define rust-rustls-0.23.49
  (crate-source "rustls" "0.23.49"
                "07y1psv5wmsissblqkid6vmzhrfyxjiiqclzkjsaawjc8ag5cl2g"))

(define rust-rustls-native-certs-0.8.4
  (crate-source "rustls-native-certs" "0.8.4"
                "0kgazl8zc1sv63qg179bz96ilzh56lzfa5k92ji7d265f4kibdfs"))

(define rust-rustls-native-certs-0.8.5
  (crate-source "rustls-native-certs" "0.8.5"
                "1i5f916arhb4gc5qipmn6d8p81q87fv549xda969i7s6qxfky1sa"))

(define rust-rustls-pemfile-2.2.0
  (crate-source "rustls-pemfile" "2.2.0"
                "0l3f3mrfkgdjrava7ibwzgwc4h3dljw3pdkbsi9rkwz3zvji9qyw"))

(define rust-rustls-pki-types-1.14.1
  (crate-source "rustls-pki-types" "1.14.1"
                "1a9pr54y0f3qr97bxpd3ahjldq0gqdld0h799xbnwdzbwxx1k9rh"))

(define rust-rustls-pki-types-1.15.1
  (crate-source "rustls-pki-types" "1.15.1"
                "15hakk4pcvr5278cazgw9qf2r7gdg09rg5pivbyd3dbyih12aj9g"))

(define rust-rustls-pki-types-1.16.0
  (crate-source "rustls-pki-types" "1.16.0"
                "1yv38vs71zaxmmx8cx0w8gm0sgi5yn96bzqw3z3dh1kvvvvkabqh"))

(define rust-rustls-platform-verifier-0.7.0
  (crate-source "rustls-platform-verifier" "0.7.0"
                "181v4d0vl53vdh2wq56vghal1zyhdgqvy4xa8r45zwz4di9y5l96"))

(define rust-rustls-platform-verifier-android-0.1.1
  (crate-source "rustls-platform-verifier-android" "0.1.1"
                "13vq6sxsgz9547xm2zbdxiw8x7ad1g8n8ax6xvxsjqszk7q6awgq"))

(define rust-rustls-webpki-0.102.8
  (crate-source "rustls-webpki" "0.102.8"
                "1sdy8ks86b7jpabpnb2px2s7f1sq8v0nqf6fnlvwzm4vfk41pjk4"))

(define rust-rustls-webpki-0.103.13
  (crate-source "rustls-webpki" "0.103.13"
                "0vkm7z9pnxz5qz66p2kmyy2pwx0g4jnsbqk5xzfhs4czcjl2ki31"))

(define rust-rustls-webpki-0.103.17
  (crate-source "rustls-webpki" "0.103.17"
                "1m9zhn7hxx8xkn16833cd6634z6l045rf72sr8zq453wi057d873"))

(define rust-rustversion-1.0.22
  (crate-source "rustversion" "1.0.22"
                "0vfl70jhv72scd9rfqgr2n11m5i9l1acnk684m2w83w0zbqdx75k"))

(define rust-rustversion-1.0.23
  (crate-source "rustversion" "1.0.23"
                "07z2a843fs80fawwflj9jwn49k9b0bd0dhhbvy0ar69vaxd72m6g"))

(define rust-ryu-1.0.23
  (crate-source "ryu" "1.0.23"
                "0zs70sg00l2fb9jwrf6cbkdyscjs53anrvai2hf7npyyfi5blx4p"))

(define rust-salsa20-0.11.0
  (crate-source "salsa20" "0.11.0"
                "0b74lra7k6xx8pdamqg9z40hyjq7my75hv50fl9zy815wxb491rg"))

(define rust-same-file-1.0.6
  (crate-source "same-file" "1.0.6"
                "00h5j1w87dmhnvbv9l8bic3y7xxsnjmssvifw2ayvgx9mb1ivz4k"))

(define rust-schannel-0.1.29
  (crate-source "schannel" "0.1.29"
                "0ffrzz5vf2s3gnzvphgb5gg8fqifvryl07qcf7q3x1scj3jbghci"))

(define rust-schannel-0.1.31
  (crate-source "schannel" "0.1.31"
                "0y30aam7anmk8ldhhnq7h921lxp06c0piz4mzdgmja8z27h5wslx"))

(define rust-scheduled-thread-pool-0.2.7
  (crate-source "scheduled-thread-pool" "0.2.7"
                "068s77f9xcpvzl70nsxk8750dzzc6f9pixajhd979815cj0ndg1w"))

(define rust-schemars-0.9.0
  (crate-source "schemars" "0.9.0"
                "0pqncln5hqbzbl2r3yayyr4a82jjf93h2cfxrn0xamvx77wr3lac"))

(define rust-schemars-1.2.1
  (crate-source "schemars" "1.2.1"
                "1k16qzpdpy6p9hrh18q2l6cwawxzyqi25f8masa13l0wm8v2zd52"))

(define rust-schemars-1.2.3
  (crate-source "schemars" "1.2.3"
                "0vnzz8smh3ixzy297898mwzfx0r5aadz2vxsbafwlxsaywk8hl5b"))

(define rust-scoped-tls-1.0.1
  (crate-source "scoped-tls" "1.0.1"
                "15524h04mafihcvfpgxd8f4bgc3k95aclz8grjkg9a0rxcvn9kz1"))

(define rust-scopeguard-1.2.0
  (crate-source "scopeguard" "1.2.0"
                "0jcz9sd47zlsgcnm1hdw0664krxwb5gczlif4qngj2aif8vky54l"))

(define rust-scrypt-0.12.0
  (crate-source "scrypt" "0.12.0"
                "1w458kzxdjj47324hqf206x883fq0q79zw4mz8ism55m35sgaynq"))

(define rust-sea-bae-0.2.2
  (crate-source "sea-bae" "0.2.2"
                "092yavrinz4zsl95pm13syynh6nsf2cinah3qn583mm891qvq2r6"))

(define rust-sea-orm-2.0.4
  (crate-source "sea-orm" "2.0.4"
                "0clslp84f9nb8c0iwf18l2rv1hn9nkcrhgs761d2jqqrmbh0ig20"))

(define rust-sea-orm-arrow-2.0.0-rc.5
  (crate-source "sea-orm-arrow" "2.0.0-rc.5"
                "193995xksdkg8m01s2m4xcl1rxj881n6q6wisxayh04f7kfdnbnf"))

(define rust-sea-orm-cli-2.0.4
  (crate-source "sea-orm-cli" "2.0.4"
                "0g5wvsfr1f8ks3y3m6hj91zfplic5884109bzviiy9z7ai59qih4"))

(define rust-sea-orm-macros-2.0.4
  (crate-source "sea-orm-macros" "2.0.4"
                "1yik6yisp2i1vrrb79x8qhfibvx53ira5n92ipkwzj0gqa0qryli"))

(define rust-sea-orm-migration-2.0.4
  (crate-source "sea-orm-migration" "2.0.4"
                "024ch3mfk86l61y9a1ljqz8qxdmzk8sdna94dbsxmmmyvcvh35q7"))

(define rust-sea-query-1.0.2
  (crate-source "sea-query" "1.0.2"
                "0ccv82pakphnb5vjbhmvpqs3fq09m28k3kayqq7fc1d7ag340q2l"))

(define rust-sea-query-derive-1.0.0
  (crate-source "sea-query-derive" "1.0.0"
                "0dvmxj0y2pb47895nfdbffl8kfix2z13lp4xp3s3rp8wj9kg9c50"))

(define rust-sea-query-sqlx-0.9.1
  (crate-source "sea-query-sqlx" "0.9.1"
                "1vwgmyrfqjf48pf6jg4src6ymciyk1cijsqqc49xlmwivff43ajf"))

(define rust-sea-schema-0.18.1
  (crate-source "sea-schema" "0.18.1"
                "1vagmsl8kfx7jw5ml1aixxwshz6n9mn8gsp9xidyjmpdrrywflrm"))

(define rust-sea-schema-derive-0.3.0
  (crate-source "sea-schema-derive" "0.3.0"
                "1w6crwc4sm3wyrgm77lhgacry24k0d3zv5rg8y4bzz9pkircigfy"))

(define rust-seahash-4.1.0
  (crate-source "seahash" "4.1.0"
                "0sxsb64np6bvnppjz5hg4rqpnkczhsl8w8kf2a5lr1c08xppn40w"))

(define rust-sec1-0.7.3
  (crate-source "sec1" "0.7.3"
                "1p273j8c87pid6a1iyyc7vxbvifrw55wbxgr0dh3l8vnbxb7msfk"))

(define rust-secp256k1-0.31.1
  (crate-source "secp256k1" "0.31.1"
                "1cj21h6jjivlwv9nd5a2rny1xvkpcvvwqgva45y8gn627ns82g1c"))

(define rust-secp256k1-sys-0.11.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "secp256k1-sys" "0.11.0"
                "0f7viv4mlpsbjajxvkrw03mndpjpx2q2sb3hv3qdmyjqf5q17ffw"))

(define rust-secrecy-0.10.3
  (crate-source "secrecy" "0.10.3"
                "0nmfsf9qm8921v2jliz08bj8zrryqar4gj3d6irqfc3kaj2az4g8"))

(define rust-secret-service-6.0.0
  (crate-source "secret-service" "6.0.0"
                "1n141idbzhhgzp8bklyv2c0gw3hr3zqx1qidj8dq98lrsi35mkh2"))

(define rust-security-framework-3.7.0
  (crate-source "security-framework" "3.7.0"
                "07fd0j29j8yczb3hd430vwz784lx9knb5xwbvqna1nbkbivvrx5p"))

(define rust-security-framework-sys-2.17.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "security-framework-sys" "2.17.0"
                "1qr0w0y9iwvmv3hwg653q1igngnc5b74xcf0679cbv23z0fnkqkc"))

(define rust-self-cell-1.3.0
  (crate-source "self_cell" "1.3.0"
                "04x883z7awzkmn5lqb67n51xynrj2pa9339jgq4j1qa94yh2rd1a"))

(define rust-semver-1.0.28
  (crate-source "semver" "1.0.28"
                "1kaimrpy876bcgi8bfj0qqfxk77zm9iz2zhn1hp9hj685z854y4a"))

(define rust-send-wrapper-0.6.0
  (crate-source "send_wrapper" "0.6.0"
                "0wrxzsh9fzgkkkms621ydnz8mj30ilyq299a8cf65jn1y72hw2yd"))

(define rust-serde-1.0.228
  (crate-source "serde" "1.0.228"
                "17mf4hhjxv5m90g42wmlbc61hdhlm6j9hwfkpcnd72rpgzm993ls"))

(define rust-serde-1.0.229
  (crate-source "serde" "1.0.229"
                "1fp04fq4a79bpm61xz1zy0pbz4kpc7d771zii1k3inmszq55jj21"))

(define rust-serde-1.0.230
  (crate-source "serde" "1.0.230"
                "1agphjlp1ay4cakcyjnniwpyc3kn3k980d3p1k771rqyc2sahdw4"))

(define rust-serde-bytes-0.11.19
  (crate-source "serde_bytes" "0.11.19"
                "1a1y1v0r9akqyvprxnmpgc0i8wybqqpvgi01mi8qxn3rkrq41m55"))

(define rust-serde-core-1.0.228
  (crate-source "serde_core" "1.0.228"
                "1bb7id2xwx8izq50098s5j2sqrrvk31jbbrjqygyan6ask3qbls1"))

(define rust-serde-core-1.0.229
  (crate-source "serde_core" "1.0.229"
                "0j1ajiha76h3nmd976il9li6975k121xa7jb39ws8n0yqp4s5p37"))

(define rust-serde-core-1.0.230
  (crate-source "serde_core" "1.0.230"
                "0a4xgplrx7pi5c4bhr68cgkfw90n9xg6jscnv78kin5hv7sbil8h"))

(define rust-serde-derive-1.0.228
  (crate-source "serde_derive" "1.0.228"
                "0y8xm7fvmr2kjcd029g9fijpndh8csv5m20g4bd76w8qschg4h6m"))

(define rust-serde-derive-1.0.229
  (crate-source "serde_derive" "1.0.229"
                "0j4k63i7h1bikxwz2c89ig0hrwbnl9mz1czn85xx99x5cc9dg9g7"))

(define rust-serde-derive-1.0.230
  (crate-source "serde_derive" "1.0.230"
                "0pmqrwi79ni485v1cm8pai5qyvg9kcydapahy2qij7rx9akprbmh"))

(define rust-serde-json-1.0.150
  (crate-source "serde_json" "1.0.150"
                "1ffgfhy9kndjnrz8lmy95pr758p2zk8dxv6yi99x0vkkni24w0g8"))

(define rust-serde-json-1.0.151
  (crate-source "serde_json" "1.0.151"
                "051zww7lvpw147vvwss1ng6w587qyrkzg75fvj08q2dfrmgbahf8"))

(define rust-serde-json-1.0.154
  (crate-source "serde_json" "1.0.154"
                "1mjby21g8fxhrsfp73yz8wg6n2f4h23ah0nczds409l53f5wrsg7"))

(define rust-serde-json-1.0.157
  (crate-source "serde_json" "1.0.157"
                "1k5rgrb1glikgq6gqn0lb9zgmj6v6gc1wp5px74xyn2bhpbhgg6y"))

(define rust-serde-path-to-error-0.1.20
  (crate-source "serde_path_to_error" "0.1.20"
                "0mxls44p2ycmnxh03zpnlxxygq42w61ws7ir7r0ba6rp5s1gza8h"))

(define rust-serde-repr-0.1.21
  (crate-source "serde_repr" "0.1.21"
                "01l987ghc17h1y9cf9xbzmcs77575mbrjf4ca2h70g15vqlicfwd"))

(define rust-serde-spanned-0.6.9
  (crate-source "serde_spanned" "0.6.9"
                "18vmxq6qfrm110caszxrzibjhy2s54n1g5w1bshxq9kjmz7y0hdz"))

(define rust-serde-spanned-1.1.1
  (crate-source "serde_spanned" "1.1.1"
                "09jzk7i6wihn3d8i3wi4j4n98ghi93c3b8m8k64nxq0ijn3vaqk6"))

(define rust-serde-spanned-1.1.3
  (crate-source "serde_spanned" "1.1.3"
                "10mpm2i41lx4jnp530fjk942myplsibbm302mx8cawcl6q57w64w"))

(define rust-serde-urlencoded-0.7.1
  (crate-source "serde_urlencoded" "0.7.1"
                "1zgklbdaysj3230xivihs30qi5vkhigg323a9m62k8jwf4a1qjfk"))

(define rust-serde-with-3.20.0
  (crate-source "serde_with" "3.20.0"
                "1qnddis0nz2yg0dl06fnhf2q3hkim0vraq8ac3xzl8xjnwn1qb77"))

(define rust-serde-with-3.25.0
  (crate-source "serde_with" "3.25.0"
                "011jkcad8gajblpxvr9j3w97w3q4ddmhy9dm75j3vrisr6kirjsn"))

(define rust-serde-with-macros-3.20.0
  (crate-source "serde_with_macros" "3.20.0"
                "1b5z2zs1flszvyfk2i5pky6qdigg82y467zlc81gpd7c723lh35r"))

(define rust-serde-with-macros-3.25.0
  (crate-source "serde_with_macros" "3.25.0"
                "07xk4v7522rblqs3297937grndkwphi6ijl6jmywggjbhry5mwfg"))

(define rust-sha1-0.10.7
  (crate-source "sha1" "0.10.7"
                "1f632d529qzz95yrprr632w1fxqkrv6b6jksjc11vnzl049lay59"))

(define rust-sha1-0.11.0
  (crate-source "sha1" "0.11.0"
                "05025pf8d8zr2qq5xyh5m3wqls1fn7813gz1mfs7551mk724rk5a"))

(define rust-sha2-0.10.9
  (crate-source "sha2" "0.10.9"
                "10xjj843v31ghsksd9sl9y12qfc48157j1xpb8v1ml39jy0psl57"))

(define rust-sha2-0.11.0
  (crate-source "sha2" "0.11.0"
                "1x15x22c5yf54ac0np5bfqnq5x0hdw4wqzpi48zwn94ma0bsfss4"))

(define rust-sha2-0.11.3
  (crate-source "sha2" "0.11.3"
                "072jwg7zdqv4b9v2mlprss2idxmwijcgq8s4hfzn8a6563a86042"))

(define rust-sharded-slab-0.1.7
  (crate-source "sharded-slab" "0.1.7"
                "1xipjr4nqsgw34k7a2cgj9zaasl2ds6jwn89886kww93d32a637l"))

(define rust-shell-words-1.1.1
  (crate-source "shell-words" "1.1.1"
                "0xzd5p53xl0ndnk63r0by52rhdrh6pd37szfxszkg73zb6ffcvyw"))

(define rust-shellexpand-3.1.2
  (crate-source "shellexpand" "3.1.2"
                "1n3y55yvh2s8cqmqb6bnz4wrlhchjd489fn1dpcc9rhnbsmlz0ij"))

(define rust-shlex-1.3.0
  (crate-source "shlex" "1.3.0"
                "0r1y6bv26c1scpxvhg2cabimrmwgbp4p3wy6syj9n0c4s3q2znhg"))

(define rust-shlex-2.0.1
  (crate-source "shlex" "2.0.1"
                "1fjsll1cd7d2bcpdij9kd6w62rpbc7qqzvydvs021vsmr1cxvypq"))

(define rust-signal-hook-0.4.4
  (crate-source "signal-hook" "0.4.4"
                "0gdm8kmi1mcd30gkxcwagxiqiasq0fhdlvrfsnybv3chln6c585j"))

(define rust-signal-hook-0.4.6
  (crate-source "signal-hook" "0.4.6"
                "0x1a06g3wn874zc0z6c09g5z03bb5abs7q3ss6dafb3pzmx49xs9"))

(define rust-signal-hook-registry-1.4.8
  (crate-source "signal-hook-registry" "1.4.8"
                "06vc7pmnki6lmxar3z31gkyg9cw7py5x9g7px70gy2hil75nkny4"))

(define rust-signal-hook-registry-1.4.9
  (crate-source "signal-hook-registry" "1.4.9"
                "0d4ah2is73j02mc6n1p738i2r6mjlwx85wp040icv4fjln1qjs78"))

(define rust-signature-1.6.4
  (crate-source "signature" "1.6.4"
                "0z3xg405pg827g6hfdprnszsdqkkbrsfx7f1dl04nv9g7cxks8vl"))

(define rust-signature-2.2.0
  (crate-source "signature" "2.2.0"
                "1pi9hd5vqfr3q3k49k37z06p7gs5si0in32qia4mmr1dancr6m3p"))

(define rust-simd-adler32-0.3.10
  (crate-source "simd-adler32" "0.3.10"
                "1sny4y2qa5mwyxx5x59ln2p02vsdh92004njlslnx98imjc9489s"))

(define rust-simd-adler32-0.3.9
  (crate-source "simd-adler32" "0.3.9"
                "0532ysdwcvzyp2bwpk8qz0hijplcdwpssr5gy5r7qwqqy5z5qgbh"))

(define rust-simd-cesu8-1.1.1
  (crate-source "simd_cesu8" "1.1.1"
                "0crcbgvyycmazji2vqj9vxn2czdyl3gxmicp4xqdzkc7pdbh3ycl"))

(define rust-simd-cesu8-1.2.1
  (crate-source "simd_cesu8" "1.2.1"
                "0wrqd06ikm48nf5f3yfamng18brz5k2asz650qp8ljfydj0immji"))

(define rust-simd-helpers-0.1.0
  (crate-source "simd_helpers" "0.1.0"
                "19idqicn9k4vhd04ifh2ff41wvna79zphdf2c81rlmpc7f3hz2cm"))

(define rust-simdutf8-0.1.5
  (crate-source "simdutf8" "0.1.5"
                "0vmpf7xaa0dnaikib5jlx6y4dxd3hxqz6l830qb079g7wcsgxag3"))

(define rust-skrifa-0.49.0
  (crate-source "skrifa" "0.49.0"
                "17bkkdm7ssnndkynpajinhn19pxr5zx97lkx6rgrmbc812v9yid7"))

(define rust-slab-0.4.12
  (crate-source "slab" "0.4.12"
                "1xcwik6s6zbd3lf51kkrcicdq2j4c1fw0yjdai2apy9467i0sy8c"))

(define rust-slotmap-1.1.1
  (crate-source "slotmap" "1.1.1"
                "0f20xf53zaysx9ydzkwwqm6hsjyb8lj2j6amhg57iln3jcy8rmdx"))

(define rust-smallvec-1.15.1
  (crate-source "smallvec" "1.15.1"
                "00xxdxxpgyq5vjnpljvkmy99xij5rxgh913ii1v16kzynnivgcb7"))

(define rust-smallvec-1.15.2
  (crate-source "smallvec" "1.15.2"
                "143wzbqf6vgapdp2z4qpl0yvlqcn17s8cnk8m28rqly808zsdmlf"))

(define rust-smallvec-1.16.6
  (crate-source "smallvec" "1.16.6"
                "0nbvgy2346gisl3kj8hh2dxvplhgzysx2mgcj2frbpnm6ljm8i1j"))

(define rust-smithay-client-toolkit-0.19.2
  (crate-source "smithay-client-toolkit" "0.19.2"
                "05h05hg4dn3v6br5jbdbs5nalk076a64s7fn6i01nqzby2hxwmrl"))

(define rust-smol-str-0.2.2
  (crate-source "smol_str" "0.2.2"
                "1bfylqf2vnqaglw58930vpxm2rfzji5gjp15a2c0kh8aj6v8ylyx"))

(define rust-socket2-0.6.4
  (crate-source "socket2" "0.6.4"
                "0ldyp5rhba15spwxj1n94xh7sjks1398c3vwpwkxkd1087nwzlaj"))

(define rust-socket2-0.6.5
  (crate-source "socket2" "0.6.5"
                "1m7diygswpvlpvrxd6ap169nxgax014jr8220nqlr3bzyb3y5lf3"))

(define rust-socket2-0.6.7
  (crate-source "socket2" "0.6.7"
                "0yzi6daanzgjs1z9gdjzq0qp01v1x553323qbywxq3zcsfvfr0kc"))

(define rust-sodiumoxide-0.2.7
  (crate-source "sodiumoxide" "0.2.7"
                "0a00rcp2vphrs8qh0477rzs6lhsng1m5i0l4qamagnf2nsnf6sz2"))

(define rust-spectrum-analyzer-0.5.2
  (crate-source "spectrum-analyzer" "0.5.2"
                "1233mvm03m57vc5qafr244dh6bga9083hns30zmias59kg7mag2b"))

(define rust-spin-0.9.9
  (crate-source "spin" "0.9.9"
                "03psal0vh1xdxp7agphw09p7kf50v3bj1zshijq1s5bkdd7jcqrp"))

(define rust-spki-0.7.3
  (crate-source "spki" "0.7.3"
                "17fj8k5fmx4w9mp27l970clrh5qa7r5sjdvbsln987xhb34dc7nr"))

(define rust-sqlx-0.9.1
  (crate-source "sqlx" "0.9.1"
                "1p8ki2xzpm1j5nr5v0a5kvaxp2nv5rxshh85pafvjpzyppgxvcgd"))

(define rust-sqlx-core-0.9.1
  (crate-source "sqlx-core" "0.9.1"
                "0wk0x9c4i53l9ymk69il0ixn2yp3i9gj18nycwjhdzssrj3rg3y0"))

(define rust-sqlx-macros-0.9.1
  (crate-source "sqlx-macros" "0.9.1"
                "0ivwlkmyw12gmq0kl9qwwzmmlbsp0wfy5vl4wqg07mkz3s5caqmz"))

(define rust-sqlx-macros-core-0.9.1
  (crate-source "sqlx-macros-core" "0.9.1"
                "1j4jlyza9ja0zf9b83gplx0zajy5q2sr439yiam89b09sv4pbzy1"))

(define rust-sqlx-mysql-0.9.1
  (crate-source "sqlx-mysql" "0.9.1"
                "0qd7sryjbj1y2pffkncf2r0zrll7mwynyhzvknjs647bjqxvkvhr"))

(define rust-sqlx-postgres-0.9.1
  (crate-source "sqlx-postgres" "0.9.1"
                "0r13xqfim1gzp0nrzv2l8qh79lnxxqrypj7gxr0fc7safqpy1sdh"))

(define rust-sqlx-sqlite-0.9.1
  (crate-source "sqlx-sqlite" "0.9.1"
                "0bk74vgcbym8zjcpnafp34883vlwyyw2sikd0js1vjyx6j5bgdl8"))

(define rust-stable-deref-trait-1.2.1
  (crate-source "stable_deref_trait" "1.2.1"
                "15h5h73ppqyhdhx6ywxfj88azmrpml9gl6zp3pwy2malqa6vxqkc"))

(define rust-static-assertions-1.1.0
  (crate-source "static_assertions" "1.1.0"
                "0gsl6xmw10gvn3zs1rv99laj5ig7ylffnh71f9l34js4nr4r7sx2"))

(define rust-stop-token-0.7.0
  (crate-source "stop-token" "0.7.0"
                "12vcmmm368qw38gyygwxpma5g2nh2kygsns3z3cv56l9xs0g94dg"))

(define rust-stringprep-0.1.5
  (crate-source "stringprep" "0.1.5"
                "1cb3jis4h2b767csk272zw92lc6jzfzvh8d6m1cd86yqjb9z6kbv"))

(define rust-strsim-0.11.1
  (crate-source "strsim" "0.11.1"
                "0kzvqlw8hxqb7y598w1s0hxlnmi84sg5vsipp3yg5na5d1rvba3x"))

(define rust-strum-0.27.2
  (crate-source "strum" "0.27.2"
                "1ksb9jssw4bg9kmv9nlgp2jqa4vnsa3y4q9zkppvl952q7vdc8xg"))

(define rust-strum-0.28.0
  (crate-source "strum" "0.28.0"
                "1ggr0if083c1mz9w33hkdjsp0iqk2fz9n49bvb73knwihydxwa4n"))

(define rust-strum-macros-0.27.2
  (crate-source "strum_macros" "0.27.2"
                "19xwikxma0yi70fxkcy1yxcv0ica8gf3jnh5gj936jza8lwcx5bn"))

(define rust-subtle-2.6.1
  (crate-source "subtle" "2.6.1"
                "14ijxaymghbl1p0wql9cib5zlwiina7kall6w7g89csprkgbvhhk"))

(define rust-syn-1.0.109
  (crate-source "syn" "1.0.109"
                "0ds2if4600bd59wsv7jjgfkayfzy3hnazs394kz6zdkmna8l3dkj"))

(define rust-syn-2.0.117
  (crate-source "syn" "2.0.117"
                "16cv7c0wbn8amxc54n4w15kxlx5ypdmla8s0gxr2l7bv7s0bhrg6"))

(define rust-syn-2.0.119
  (crate-source "syn" "2.0.119"
                "15vjy620l91a3q4n4f4gzhnflmdr6pnm38v2m6cpk86i8av32a47"))

(define rust-syn-3.0.10
  (crate-source "syn" "3.0.10"
                "0ygaz8ccgap0vb0faifk1xv1p2sayg490r038fab1c57lfzcrsaa"))

(define rust-syn-3.0.3
  (crate-source "syn" "3.0.3"
                "18srnql3cd39j9q6hf1az02p67rlr1rf6njx9zx4vxj9i3jvmsak"))

(define rust-syn-3.0.4
  (crate-source "syn" "3.0.4"
                "17v4ac61x0hvj1879ywqzlwhyzg7n9lr9zniwrsif3b1ykfmq9z6"))

(define rust-sync-wrapper-1.0.2
  (crate-source "sync_wrapper" "1.0.2"
                "0qvjyasd6w18mjg5xlaq5jgy84jsjfsvmnn12c13gypxbv75dwhb"))

(define rust-sync-wrapper-1.0.3
  (crate-source "sync_wrapper" "1.0.3"
                "1fxfym3nxfiywj6kfihg67m2pa8sbjgb8qnija1rnccrk2gybqiq"))

(define rust-synstructure-0.13.2
  (crate-source "synstructure" "0.13.2"
                "1lh9lx3r3jb18f8sbj29am5hm9jymvbwh6jb1izsnnxgvgrp12kj"))

(define rust-synstructure-0.14.0
  (crate-source "synstructure" "0.14.0"
                "00kzyz38xqvs7x1dn6rp64y0ckly4m7ywf3qk3qkgqfzs3nh85wh"))

(define rust-sysinfo-0.38.4
  (crate-source "sysinfo" "0.38.4"
                "0bx5wjp16cyckr9c0fxzrfcx54g4aa15f1k47kmqsl7yicpnmawj"))

(define rust-sysinfo-0.39.3
  (crate-source "sysinfo" "0.39.3"
                "15mskbv4bjdicg6phhqz85fkfqml9bgsv2p2jzla7k8gq4wdkl11"))

(define rust-sysinfo-0.39.6
  (crate-source "sysinfo" "0.39.6"
                "1rk12gjbharifw5m80ag4fyi4by2y7m5vlp69wfbf5c98kwis1yj"))

(define rust-syslog-7.0.0
  (crate-source "syslog" "7.0.0"
                "044z9mq055a9k6k8i8d725ixww2pqybz6pa5a78bfy9kl401b7q1"))

(define rust-system-configuration-0.7.0
  (crate-source "system-configuration" "0.7.0"
                "12rwilylzc625qnxl30h5kf8wj5ka61zjrwpmb034cd0mc6ksgx1"))

(define rust-system-configuration-sys-0.6.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "system-configuration-sys" "0.6.0"
                "1i5sqrmgy58l4704hibjbl36hclddglh73fb3wx95jnmrq81n7cf"))

(define rust-system-deps-7.0.8
  (crate-source "system-deps" "7.0.8"
                "1rwnfw9dm6ck65a7lfjfpn2c91gwj88brz2i09z3fdbknvz3asir"))

(define rust-tap-1.0.1
  (crate-source "tap" "1.0.1"
                "0sc3gl4nldqpvyhqi3bbd0l9k7fngrcl4zs47n314nqqk4bpx4sm"))

(define rust-target-lexicon-0.13.5
  (crate-source "target-lexicon" "0.13.5"
                "1jm6lmf9hsn7ri2d6v9gg6fy24lylhskh6pbxh71f82wdxd97dmd"))

(define rust-tauri-winrt-notification-0.8.1
  (crate-source "tauri-winrt-notification" "0.8.1"
                "0dnbghfcx348ryhqxmf952nnsmsr75zd96zd4biwk3yj9wsnqypk"))

(define rust-temp-dir-0.1.16
  (crate-source "temp-dir" "0.1.16"
                "0r09qwiiqm8pk6inaqmmp0h6zjg9py6m1dkcwqgghv21x5cnf5w3"))

(define rust-tempfile-3.27.0
  (crate-source "tempfile" "3.27.0"
                "1gblhnyfjsbg9wjg194n89wrzah7jy3yzgnyzhp56f3v9jd7wj9j"))

(define rust-termcolor-1.4.1
  (crate-source "termcolor" "1.4.1"
                "0mappjh3fj3p2nmrg4y7qv94rchwi9mzmgmfflr8p2awdj7lyy86"))

(define rust-termtree-0.5.1
  (crate-source "termtree" "0.5.1"
                "10s610ax6nb70yi7xfmwcb6d3wi9sj5isd0m63gy2pizr2zgwl4g"))

(define rust-thiserror-1.0.69
  (crate-source "thiserror" "1.0.69"
                "0lizjay08agcr5hs9yfzzj6axs53a2rgx070a1dsi3jpkcrzbamn"))

(define rust-thiserror-2.0.18
  (crate-source "thiserror" "2.0.18"
                "1i7vcmw9900bvsmay7mww04ahahab7wmr8s925xc083rpjybb222"))

(define rust-thiserror-2.0.19
  (crate-source "thiserror" "2.0.19"
                "1ngwxsjsa64v1n7vb90h2b0i3fqk1piwaf0z6fqdacqfhjc3b909"))

(define rust-thiserror-2.0.20
  (crate-source "thiserror" "2.0.20"
                "0kxs6p295jffxhzaxpxv1dwaaf5iqlm6sx8h0djp6ancbxgj71pc"))

(define rust-thiserror-2.0.21
  (crate-source "thiserror" "2.0.21"
                "17hq1lh5dyr3bkc7zzjrbrp4qgkvhc48kgq1n5fdxkindaw2rr89"))

(define rust-thiserror-impl-1.0.69
  (crate-source "thiserror-impl" "1.0.69"
                "1h84fmn2nai41cxbhk6pqf46bxqq1b344v8yz089w1chzi76rvjg"))

(define rust-thiserror-impl-2.0.18
  (crate-source "thiserror-impl" "2.0.18"
                "1mf1vrbbimj1g6dvhdgzjmn6q09yflz2b92zs1j9n3k7cxzyxi7b"))

(define rust-thiserror-impl-2.0.19
  (crate-source "thiserror-impl" "2.0.19"
                "1ka10pqy1g8zy5al9m8yadg30jp8hx0q80j8awmd8131yw6gxjs3"))

(define rust-thiserror-impl-2.0.20
  (crate-source "thiserror-impl" "2.0.20"
                "1bwjc94gi0xn5jz26h1a8bjj1wdkvvr6jifamyc4mp9n28zcs15w"))

(define rust-thiserror-impl-2.0.21
  (crate-source "thiserror-impl" "2.0.21"
                "0945n8agp7kg6n6b35yyjb4g5xv2q22vrw15h6jj1nw76a99flgy"))

(define rust-thread-local-1.1.10
  (crate-source "thread_local" "1.1.10"
                "0w20g2pfdcp8pz3gds0bzksv6mxk802szca8qlr3701jdm69rn8s"))

(define rust-thread-local-1.1.9
  (crate-source "thread_local" "1.1.9"
                "1191jvl8d63agnq06pcnarivf63qzgpws5xa33hgc92gjjj4c0pn"))

(define rust-threadpool-1.8.1
  (crate-source "threadpool" "1.8.1"
                "1amgfyzvynbm8pacniivzq9r0fh3chhs7kijic81j76l6c5ycl6h"))

(define rust-tiff-0.11.3
  (crate-source "tiff" "0.11.3"
                "0lmw68ic77sixk17r4rl2vsv00rqhja3yj2h9p5bcd9x6krylgxn"))

(define rust-time-0.3.47
  (crate-source "time" "0.3.47"
                "0b7g9ly2iabrlgizliz6v5x23yq5d6bpp0mqz6407z1s526d8fvl"))

(define rust-time-0.3.54
  (crate-source "time" "0.3.54"
                "0i12170vw516jprmbv385krw75nyn7kwfp48nqybgfpnkximw79y"))

(define rust-time-0.3.55
  (crate-source "time" "0.3.55"
                "0d6iyws47z50zlksf5m3cflxvjrcgfhjglhn112gmpahxjappf6d"))

(define rust-time-core-0.1.8
  (crate-source "time-core" "0.1.8"
                "1jidl426mw48i7hjj4hs9vxgd9lwqq4vyalm4q8d7y4iwz7y353n"))

(define rust-time-core-0.1.9
  (crate-source "time-core" "0.1.9"
                "028ix0ax7ixp1h1k5zsqwgw85w6y1q32irslma7ci6ddd5kr074y"))

(define rust-time-macros-0.2.27
  (crate-source "time-macros" "0.2.27"
                "058ja265waq275wxvnfwavbz9r1hd4dgwpfn7a1a9a70l32y8w1f"))

(define rust-time-macros-0.2.32
  (crate-source "time-macros" "0.2.32"
                "11gdd3b81mj8i0h114qfjjzm8j2rz2mhr9byr0ksjbldli196s3y"))

(define rust-tiny-keccak-2.0.2
  (crate-source "tiny-keccak" "2.0.2"
                "0dq2x0hjffmixgyf6xv9wgsbcxkd65ld0wrfqmagji8a829kg79c"))

(define rust-tinystr-0.8.3
  (crate-source "tinystr" "0.8.3"
                "0vfr8x285w6zsqhna0a9jyhylwiafb2kc8pj2qaqaahw48236cn8"))

(define rust-tinystr-0.8.5
  (crate-source "tinystr" "0.8.5"
                "06l0g5wy57a43bd1qvk92xd5dpnz3qk949vbx3wmhk8m73141j5b"))

(define rust-tinytemplate-1.2.1
  (crate-source "tinytemplate" "1.2.1"
                "1g5n77cqkdh9hy75zdb01adxn45mkh9y40wdr7l68xpz35gnnkdy"))

(define rust-tinyvec-1.11.0
  (crate-source "tinyvec" "1.11.0"
                "1wvycrghzmaysnw34kzwnf0mfx6r75045s24r214wnnjadqfcq9y"))

(define rust-tinyvec-1.12.0
  (crate-source "tinyvec" "1.12.0"
                "0zxaid976y60f4722vjhfnwcbydmzpwva7p03aqzl15gl3dblkmv"))

(define rust-tinyvec-1.13.3
  (crate-source "tinyvec" "1.13.3"
                "1vphg4gnlpykjy5h4v7r8nl38ij4zr9qyh7qd34ddvwjyqaa6g7x"))

(define rust-tinyvec-macros-0.1.1
  (crate-source "tinyvec_macros" "0.1.1"
                "081gag86208sc3y6sdkshgw3vysm5d34p431dzw0bshz66ncng0z"))

(define rust-tokio-1.52.3
  (crate-source "tokio" "1.52.3"
                "1zpzazypkg61sw91na1m85x5s4rsjym335fwwhwm1hcs70dz1iwg"))

(define rust-tokio-1.53.1
  (crate-source "tokio" "1.53.1"
                "1v8b3b45pkpbibls75yniqbvx5dlks2708141ljni5mnf6lawb10"))

(define rust-tokio-1.54.1
  (crate-source "tokio" "1.54.1"
                "18wn0c3yvy6ld8yis0fw6rqkc4rwnmv5mav4fan6zljqa8jx6bxm"))

(define rust-tokio-1.54.2
  (crate-source "tokio" "1.54.2"
                "04kksrh2zimyd0177vb379h8v26aqd35y5jiv62mvhl69qyjsw7p"))

(define rust-tokio-macros-2.7.0
  (crate-source "tokio-macros" "2.7.0"
                "15m4f37mdafs0gg36sh0rskm1i768lb7zmp8bw67kaxr3avnqniq"))

(define rust-tokio-macros-2.7.2
  (crate-source "tokio-macros" "2.7.2"
                "03kvy2r5gr4zccm4vdx8vvv3q69kbjc1b006rs11aibz74m3lxvq"))

(define rust-tokio-native-tls-0.3.1
  (crate-source "tokio-native-tls" "0.3.1"
                "1wkfg6zn85zckmv4im7mv20ca6b1vmlib5xwz9p7g19wjfmpdbmv"))

(define rust-tokio-rustls-0.25.0
  (crate-source "tokio-rustls" "0.25.0"
                "03w6d5aqqf084rmcmrsyq5grhydl53blaiqcl0i2yfnv187hqpkp"))

(define rust-tokio-rustls-0.26.4
  (crate-source "tokio-rustls" "0.26.4"
                "0qggwknz9w4bbsv1z158hlnpkm97j3w8v31586jipn99byaala8p"))

(define rust-tokio-rustls-0.26.6
  (crate-source "tokio-rustls" "0.26.6"
                "1nq5s413p6hkwrgjrpag1gi2mnjajpbszqhmhbpnkmfdq9w2dk69"))

(define rust-tokio-stream-0.1.18
  (crate-source "tokio-stream" "0.1.18"
                "0w3cj33605ab58wqd382gnla5pnd9hnr00xgg333np5bka04knij"))

(define rust-tokio-stream-0.1.19
  (crate-source "tokio-stream" "0.1.19"
                "02s2ag7j40z8kx3yjy2g28l1wangawp3f1wlnwk7r99b105nzl53"))

(define rust-tokio-util-0.7.18
  (crate-source "tokio-util" "0.7.18"
                "1600rd47pylwn7cap1k7s5nvdaa9j7w8kqigzp1qy7mh0p4cxscs"))

(define rust-tokio-util-0.7.19
  (crate-source "tokio-util" "0.7.19"
                "0licqrhrawysjrsr0qw3cgzkkjph7090hlcqcm45aazmkg81aj29"))

(define rust-tokio-util-0.7.20
  (crate-source "tokio-util" "0.7.20"
                "0jwagxx9vr940rlxjh0y7zimd2cbxqbjym5nz73byvm93d2wyr74"))

(define rust-toml-0.8.23
  (crate-source "toml" "0.8.23"
                "0qnkrq4lm2sdhp3l6cb6f26i8zbnhqb7mhbmksd550wxdfcyn6yw"))

(define rust-toml-0.9.12+spec-1.1.0
  (crate-source "toml" "0.9.12+spec-1.1.0"
                "0qwqbrymqn88mg2yqyq3rj52z6p20448z0jxdbpjsbpwg5g894ng"))

(define rust-toml-1.1.2+spec-1.1.0
  (crate-source "toml" "1.1.2+spec-1.1.0"
                "1vpggpamqhw4852kic7465zsidczsla06wz6friqkkfbhigd3ww1"))

(define rust-toml-1.1.3+spec-1.1.0
  (crate-source "toml" "1.1.3+spec-1.1.0"
                "0g2c3lqf61ss14ak0lzg5r8fvsx8mnclzldfzk28y74lzb6nxjak"))

(define rust-toml-1.2.3+spec-1.1.0
  (crate-source "toml" "1.2.3+spec-1.1.0"
                "0wyhhdmlk1ynnja8azr2pd92x7pvyglpdzl9xr1zmhc5jipg5c96"))

(define rust-toml-datetime-0.6.11
  (crate-source "toml_datetime" "0.6.11"
                "077ix2hb1dcya49hmi1avalwbixmrs75zgzb3b2i7g2gizwdmk92"))

(define rust-toml-datetime-0.7.5+spec-1.1.0
  (crate-source "toml_datetime" "0.7.5+spec-1.1.0"
                "0iqkgvgsxmszpai53dbip7sf2igic39s4dby29dbqf1h9bnwzqcj"))

(define rust-toml-datetime-1.1.1+spec-1.1.0
  (crate-source "toml_datetime" "1.1.1+spec-1.1.0"
                "1mws2mkkf46l7inn77azhm0vdwxngv9vsbhbl0ah33p2c9gzcr9i"))

(define rust-toml-datetime-1.1.3+spec-1.1.0
  (crate-source "toml_datetime" "1.1.3+spec-1.1.0"
                "0jbfdgsl0vw6f394cifqm62d8q0aiiima891v2i7c8fdhg42agqp"))

(define rust-toml-edit-0.22.27
  (crate-source "toml_edit" "0.22.27"
                "16l15xm40404asih8vyjvnka9g0xs9i4hfb6ry3ph9g419k8rzj1"))

(define rust-toml-edit-0.25.12+spec-1.1.0
  (crate-source "toml_edit" "0.25.12+spec-1.1.0"
                "1mx5paq837rjw7w51zprrjynk1vaig9yzxfqz9ac79jmd7f3w5fj"))

(define rust-toml-edit-0.25.13+spec-1.1.0
  (crate-source "toml_edit" "0.25.13+spec-1.1.0"
                "16xgmjdnxssdpj7rjyimsk4fqbv29g8zl7zhdbc6dxrf9mz3cxb9"))

(define rust-toml-edit-0.25.21+spec-1.1.0
  (crate-source "toml_edit" "0.25.21+spec-1.1.0"
                "1946x2mzf8x8f05cfw4i7qzj3ij83qjmrc36xi1z6nyy8smpsjc8"))

(define rust-toml-parser-1.1.2+spec-1.1.0
  (crate-source "toml_parser" "1.1.2+spec-1.1.0"
                "09kmzc55a0j21whm290wlf5a8b18a0qc87a1s8sncrckc6wfkax2"))

(define rust-toml-parser-1.1.7+spec-1.1.0
  (crate-source "toml_parser" "1.1.7+spec-1.1.0"
                "06j3yfigg3h1jyxhcyf8vqrb3xbrc5p35a4ipp1nd5ws0ip8vchb"))

(define rust-toml-write-0.1.2
  (crate-source "toml_write" "0.1.2"
                "008qlhqlqvljp1gpp9rn5cqs74gwvdgbvs92wnpq8y3jlz4zi6ax"))

(define rust-toml-writer-1.1.1+spec-1.1.0
  (crate-source "toml_writer" "1.1.1+spec-1.1.0"
                "1nwjhvvrxz8f4ck1qi4xcz2x9qhpci37nrknhxxf9sqk22dsyvbm"))

(define rust-toml-writer-1.1.2+spec-1.1.0
  (crate-source "toml_writer" "1.1.2+spec-1.1.0"
                "1lk6pqf9mac3v1x6282n6a66qx5b18c8f4a23bsd0nk658x3amkx"))

(define rust-toml-writer-1.2.0+spec-1.1.0
  (crate-source "toml_writer" "1.2.0+spec-1.1.0"
                "0fp14qh313y31pqddn2bhk01l7ygx70f9fxfhgpma77i01vvp780"))

(define rust-tonic-0.14.6
  (crate-source "tonic" "0.14.6"
                "1vs5ci6z6b9xhfsnx4s8qx6bqi1zzcrxncjp71147a0gqwc5aamc"))

(define rust-tonic-prost-0.14.6
  (crate-source "tonic-prost" "0.14.6"
                "184y40nf0iyzc5rg32ivgd88snv68sqy1kchynn55r1vhml9z12h"))

(define rust-tower-0.5.3
  (crate-source "tower" "0.5.3"
                "1m5i3a2z1sgs8nnz1hgfq2nr4clpdmizlp1d9qsg358ma5iyzrgb"))

(define rust-tower-http-0.6.11
  (crate-source "tower-http" "0.6.11"
                "0h08wjgs3hwnq11iwwzlmnabn1h4cl0fzd48svaccvqffkiggz2c"))

(define rust-tower-layer-0.3.3
  (crate-source "tower-layer" "0.3.3"
                "03kq92fdzxin51w8iqix06dcfgydyvx7yr6izjq0p626v9n2l70j"))

(define rust-tower-service-0.3.3
  (crate-source "tower-service" "0.3.3"
                "1hzfkvkci33ra94xjx64vv3pp0sq346w06fpkcdwjcid7zhvdycd"))

(define rust-tracing-0.1.44
  (crate-source "tracing" "0.1.44"
                "006ilqkg1lmfdh3xhg3z762izfwmxcvz0w7m4qx2qajbz9i1drv3"))

(define rust-tracing-0.1.45
  (crate-source "tracing" "0.1.45"
                "0xqysxc81vwqnfxmvj0bvdhn8qcbnjyfzvv78hnspc9j731w8qcj"))

(define rust-tracing-attributes-0.1.31
  (crate-source "tracing-attributes" "0.1.31"
                "1np8d77shfvz0n7camx2bsf1qw0zg331lra0hxb4cdwnxjjwz43l"))

(define rust-tracing-attributes-0.1.32
  (crate-source "tracing-attributes" "0.1.32"
                "0r7gkx80bwbc55hmmwxcz4wgj3s9ml22pbl4fp3rl563ngniigx1"))

(define rust-tracing-core-0.1.36
  (crate-source "tracing-core" "0.1.36"
                "16mpbz6p8vd6j7sf925k9k8wzvm9vdfsjbynbmaxxyq6v7wwm5yv"))

(define rust-tracing-core-0.1.37
  (crate-source "tracing-core" "0.1.37"
                "0prisppgkkpsrby6rdzb4llgzb64yvllamxknpnd09198jnnikim"))

(define rust-tracing-log-0.2.0
  (crate-source "tracing-log" "0.2.0"
                "1hs77z026k730ij1a9dhahzrl0s073gfa2hm5p0fbl0b80gmz1gf"))

(define rust-tracing-subscriber-0.3.23
  (crate-source "tracing-subscriber" "0.3.23"
                "06fkr0qhggvrs861d7f74pn3i3a10h5jsp4n70jj9ys5b675fzyb"))

(define rust-tracing-subscriber-0.3.24
  (crate-source "tracing-subscriber" "0.3.24"
                "04y2g18l15vvrfjcr6rahrcdx5nbh3npr46hl01yyrzwydpav64y"))

(define rust-trait-variant-0.1.3
  (crate-source "trait-variant" "0.1.3"
                "1lyrcbi8xv83dgr45rphpb07j62bh1av9wl3qb2fvxkhm1kli6mi"))

(define rust-tree-magic-mini-3.2.2
  (crate-source "tree_magic_mini" "3.2.2"
                "19nm2hkspb8p4gxgk442b1hmbbh9l5fnf7w3nli6rfhw0s85nxmq"))

(define rust-try-lock-0.2.5
  (crate-source "try-lock" "0.2.5"
                "0jqijrrvm1pyq34zn1jmy2vihd4jcrjlvsh4alkjahhssjnsn8g4"))

(define rust-type-map-0.5.1
  (crate-source "type-map" "0.5.1"
                "143v32wwgpymxfy4y8s694vyq0wdi7li4s5dmms5w59nj2yxnc6b"))

(define rust-typenum-1.20.1
  (crate-source "typenum" "1.20.1"
                "086s9ly0906kw5yw41249fba97w5zfxf03pyfwdkffvcprqfixdn"))

(define rust-typewit-1.15.2
  (crate-source "typewit" "1.15.2"
                "1xmmbcykcn6xrsrp8dd3bfdy6j70c4ccmf89cb0cp18p36ra0k11"))

(define rust-uds-windows-1.2.1
  (crate-source "uds_windows" "1.2.1"
                "0vidqwwfgn8wyzvbxiqil787b4wyqjia50zpdbbjqx7n8wlgpxpj"))

(define rust-unicase-2.10.0
  (crate-source "unicase" "2.10.0"
                "13x2h9s4jhch7rknqkqb1pb35irpj00fswy9ssgh0dm0qsnc6z1m"))

(define rust-unicode-bidi-0.3.18
  (crate-source "unicode-bidi" "0.3.18"
                "1xcxwbsqa24b8vfchhzyyzgj0l6bn51ib5v8j6krha0m77dva72w"))

(define rust-unicode-general-category-1.1.0
  (crate-source "unicode-general-category" "1.1.0"
                "0zv7q4fdnlawjxd75bpxfll33sf3db09xd13sv85pblkq7fkp68b"))

(define rust-unicode-ident-1.0.24
  (crate-source "unicode-ident" "1.0.24"
                "0xfs8y1g7syl2iykji8zk5hgfi5jw819f5zsrbaxmlzwsly33r76"))

(define rust-unicode-ident-1.0.27
  (crate-source "unicode-ident" "1.0.27"
                "0qv54hz0sxmspjyr162z3435pnyylzjjhx3j4k1s359pqgb59ix2"))

(define rust-unicode-normalization-0.1.25
  (crate-source "unicode-normalization" "0.1.25"
                "1s76dcrxw7vs32yhpi0p074apdc3s7lak7809f3qvclwij3zdm2z"))

(define rust-unicode-normalization-0.1.26
  (crate-source "unicode-normalization" "0.1.26"
                "0pd8b0kx8kf0zkfzhr1xn3q5kfwwgsn07q8ykaxb722j7nq3zkbm"))

(define rust-unicode-properties-0.1.5
  (crate-source "unicode-properties" "0.1.5"
                "0cqq9jq11jnxr8x8cxa0c1fz5q0k2kz1r00jadsvms10xf3x4flr"))

(define rust-unicode-segmentation-1.13.3
  (crate-source "unicode-segmentation" "1.13.3"
                "1a47zaq83p386r3baq4m018xd5q4q0grdg56i1x042dzn71x7xf6"))

(define rust-unicode-segmentation-1.14.0
  (crate-source "unicode-segmentation" "1.14.0"
                "1p4dvyvlrnr8fpsbzmbgw9vz3h29ijdzx2vj42rwkj58yz5rnc4d"))

(define rust-unicode-width-0.2.2
  (crate-source "unicode-width" "0.2.2"
                "0m7jjzlcccw716dy9423xxh0clys8pfpllc5smvfxrzdf66h9b5l"))

(define rust-unicode-width-0.2.3
  (crate-source "unicode-width" "0.2.3"
                "0mymrsdklcgys4fndds2h2hasij36gyalcqy4nghb4k9hxqq8wfa"))

(define rust-unicode-xid-0.2.6
  (crate-source "unicode-xid" "0.2.6"
                "0lzqaky89fq0bcrh6jj6bhlz37scfd8c7dsj5dq7y32if56c1hgb"))

(define rust-unit-prefix-0.5.2
  (crate-source "unit-prefix" "0.5.2"
                "18xr6yhdvlxrv51y6js9npa3qhkzc5b1z4skr5kfzn7kkd449rc1"))

(define rust-universal-hash-0.5.1
  (crate-source "universal-hash" "0.5.1"
                "1sh79x677zkncasa95wz05b36134822w6qxmi1ck05fwi33f47gw"))

(define rust-untrusted-0.9.0
  (crate-source "untrusted" "0.9.0"
                "1ha7ib98vkc538x0z60gfn0fc5whqdd85mb87dvisdcaifi6vjwf"))

(define rust-url-2.5.8
  (crate-source "url" "2.5.8"
                "1v8f7nx3hpr1qh76if0a04sj08k86amsq4h8cvpw6wvk76jahrzz"))

(define rust-url-2.5.9
  (crate-source "url" "2.5.9"
                "06ivkcv3ljdrp34vlr8n2byyzk7m43q4r3g8ggqhwb5lgd0d437h"))

(define rust-urlencoding-2.1.3
  (crate-source "urlencoding" "2.1.3"
                "1nj99jp37k47n0hvaz5fvz7z6jd0sb4ppvfy3nphr1zbnyixpy6s"))

(define rust-users-0.11.0
  (crate-source "users" "0.11.0"
                "0cmhafhhka2yya66yrprlv33kg7rm1xh1pyalbjp6yr6dxnhzk14"))

(define rust-utf-types-1.0.0
  (crate-source "utf_types" "1.0.0"
                "1dhbsnxfxxbg9a13anjfax5i7jyd51nkngs5g1r3c2lqhr944frs"))

(define rust-utf8-iter-1.0.4
  (crate-source "utf8_iter" "1.0.4"
                "1gmna9flnj8dbyd8ba17zigrp9c4c3zclngf5lnb5yvz1ri41hdn"))

(define rust-utf8-iter-1.1.0
  (crate-source "utf8_iter" "1.1.0"
                "1w7d0f7xc46qfmb7m6zy5y6in1mblmzbhcyhx766zhkiwp9xjfxg"))

(define rust-utf8-width-0.1.8
  (crate-source "utf8-width" "0.1.8"
                "14d08vrz878wqpmqw46yl5l1vwmdf00zx4i49z8iahdmf3cw14hj"))

(define rust-utf8-width-0.1.9
  (crate-source "utf8-width" "0.1.9"
                "0jn95l8nv80wrph8195hr9g43iclqadhc90dspnh71slrsnpr6hm"))

(define rust-utf8parse-0.2.2
  (crate-source "utf8parse" "0.2.2"
                "088807qwjq46azicqwbhlmzwrbkz7l4hpw43sdkdyyk524vdxaq6"))

(define rust-uuid-1.23.2
  (crate-source "uuid" "1.23.2"
                "1xy942s4z0bi8p3441wvd4ry3hx6ry1c7s6fgrr38462xqybhn6j"))

(define rust-uuid-1.24.0
  (crate-source "uuid" "1.24.0"
                "0faj5x0zgri8m3i8dv9qgyhiwqwdyhbl2g351cp3iin4ynk26fdz"))

(define rust-uuid-1.29.3
  (crate-source "uuid" "1.29.3"
                "0r1v5bh3xrdqgrywfmg9yqplyjm018a5gs0345qvvx52zxfv251w"))

(define rust-v-frame-0.3.9
  (crate-source "v_frame" "0.3.9"
                "1qkvb4ks33zck931vzqckjn36hkngj6l2cwmvfsnlpc7r0kpfsv6"))

(define rust-valuable-0.1.1
  (crate-source "valuable" "0.1.1"
                "0r9srp55v7g27s5bg7a2m095fzckrcdca5maih6dy9bay6fflwxs"))

(define rust-vcpkg-0.2.15
  (crate-source "vcpkg" "0.2.15"
                "09i4nf5y8lig6xgj3f7fyrvzd3nlaw4znrihw8psidvv5yk4xkdc"))

(define rust-vello-common-0.4.0
  (crate-source "vello_common" "0.4.0"
                "0rpinbdp4sr9yrmndplp7jbzlzy6viqm90mxq5hlh8iqhl0lg53d"))

(define rust-vello-cpu-0.4.0
  (crate-source "vello_cpu" "0.4.0"
                "1grywgpxdxh5j3f45xyh1gvjs53pi8nh876bhf3smly542vksssx"))

(define rust-version-check-0.9.5
  (crate-source "version_check" "0.9.5"
                "0nhhi4i5x89gm911azqbn7avs9mdacw2i3vcz3cnmz3mv4rqz4hb"))

(define rust-version-compare-0.2.1
  (crate-source "version-compare" "0.2.1"
                "03nziqxwnxlizl42cwsx33vi5xd2cf2jnszhh9rzay7g6xl8bhh3"))

(define rust-wait-timeout-0.2.1
  (crate-source "wait-timeout" "0.2.1"
                "04azqv9mnfxgvnc8j2wp362xraybakh2dy1nj22gj51rdl93pb09"))

(define rust-walkdir-2.5.0
  (crate-source "walkdir" "2.5.0"
                "0jsy7a710qv8gld5957ybrnc07gavppp963gs32xk4ag8130jy99"))

(define rust-walkdir-2.5.1
  (crate-source "walkdir" "2.5.1"
                "00sl8ykyfwcpr9xwdjh1nawdkjhz0238a398h94n1i2jfidjjbml"))

(define rust-want-0.3.1
  (crate-source "want" "0.3.1"
                "03hbfrnvqqdchb5kgxyavb9jabwza0dmh2vw5kg0dq8rxl57d9xz"))

(define rust-want-0.3.2
  (crate-source "want" "0.3.2"
                "02zdlaqarwm9x3z1l0vm61mv8f6mv0kp4izgnxlfibqhv46xsk7c"))

(define rust-wasi-0.11.1+wasi-snapshot-preview1
  (crate-source "wasi" "0.11.1+wasi-snapshot-preview1"
                "0jx49r7nbkbhyfrfyhz0bm4817yrnxgd3jiwwwfv0zl439jyrwyc"))

(define rust-wasip2-1.0.3+wasi-0.2.9
  (crate-source "wasip2" "1.0.3+wasi-0.2.9"
                "1mi3w855dz99xzjqc4aa8c9q5b6z1y5c963pkk4cvmr6vdr4c1i0"))

(define rust-wasip2-1.0.4+wasi-0.2.12
  (crate-source "wasip2" "1.0.4+wasi-0.2.12"
                "11wl7lqwq4pbmlmzr6n7bwz0hzy1z6sxc4554bkmrr86w4vznzmn"))

(define rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
  (crate-source "wasip3" "0.4.0+wasi-0.3.0-rc-2026-01-06"
                "19dc8p0y2mfrvgk3qw3c3240nfbylv22mvyxz84dqpgai2zzha2l"))

(define rust-wasm-bindgen-0.2.122
  (crate-source "wasm-bindgen" "0.2.122"
                "02flix96brsb2r1i3grnikii302iqpdm337kl3xv5lklz5v4bl1y"))

(define rust-wasm-bindgen-0.2.126
  (crate-source "wasm-bindgen" "0.2.126"
                "197rma4qg1kb8l4bl7857pgszzval8s1w740g9myyjh92467q1jb"))

(define rust-wasm-bindgen-0.2.130
  (crate-source "wasm-bindgen" "0.2.130"
                "071xi9mqha1vdrxsjgndjgcf0azkl8g5yahkn2qbiiynvla1q650"))

(define rust-wasm-bindgen-futures-0.4.72
  (crate-source "wasm-bindgen-futures" "0.4.72"
                "03qb24gfr072rk8hb69glfdc8yhqqqq2rhy3j5i0ps8sk79dnwwl"))

(define rust-wasm-bindgen-futures-0.4.76
  (crate-source "wasm-bindgen-futures" "0.4.76"
                "0799v92cpaprapnmpaflc51sdnz362q2fsjdqnwiq8ij1wsg2bf6"))

(define rust-wasm-bindgen-futures-0.4.80
  (crate-source "wasm-bindgen-futures" "0.4.80"
                "00f5mq5rx8wzbq98svcjbb4r79i7k15d08nb1kb8ldmmghrf052y"))

(define rust-wasm-bindgen-macro-0.2.122
  (crate-source "wasm-bindgen-macro" "0.2.122"
                "1inyl55bvdifx7l60q9wl0ivmw7236jg7jqmcqpxhsx3knq52qci"))

(define rust-wasm-bindgen-macro-0.2.126
  (crate-source "wasm-bindgen-macro" "0.2.126"
                "1cda6wl5zyiy7777cfgrix7fhpaqba55l5zpqj4zig7ng7jyaz0n"))

(define rust-wasm-bindgen-macro-0.2.130
  (crate-source "wasm-bindgen-macro" "0.2.130"
                "1ncfybmdiczbsjz8a257a13k8n7dnl15khvgjrkbzgcslc11m4vf"))

(define rust-wasm-bindgen-macro-support-0.2.122
  (crate-source "wasm-bindgen-macro-support" "0.2.122"
                "0pjw5kc2mbfz59agk5l21kh4hxzp94rygdvsnr4f3z6b5hv4g419"))

(define rust-wasm-bindgen-macro-support-0.2.126
  (crate-source "wasm-bindgen-macro-support" "0.2.126"
                "03iq412frl2py55skwb3ya08xha0cf6q22zr5kqlwbr675w7r6gk"))

(define rust-wasm-bindgen-macro-support-0.2.130
  (crate-source "wasm-bindgen-macro-support" "0.2.130"
                "0fm58fh6gkhlmi15rhzvcgz35x5s6kkvi9ik3s1vsmg4h11bb91c"))

(define rust-wasm-bindgen-shared-0.2.122
  (crate-source "wasm-bindgen-shared" "0.2.122"
                "0ds4mmfqvxwc5fp33hn0jblf0f6b4lghrd9mpkls66zic4n9p4ls"))

(define rust-wasm-bindgen-shared-0.2.126
  (crate-source "wasm-bindgen-shared" "0.2.126"
                "097a3kbjls447s1lwr41l21x5crrh5vq3h6zsxccz7slrjq4q6yw"))

(define rust-wasm-bindgen-shared-0.2.130
  (crate-source "wasm-bindgen-shared" "0.2.130"
                "17iq85zyk1z7hq533c0apj5ix0y0ks35fbszxv31cl3jk0vrq7rv"))

(define rust-wasm-encoder-0.244.0
  (crate-source "wasm-encoder" "0.244.0"
                "06c35kv4h42vk3k51xjz1x6hn3mqwfswycmr6ziky033zvr6a04r"))

(define rust-wasm-metadata-0.244.0
  (crate-source "wasm-metadata" "0.244.0"
                "02f9dhlnryd2l7zf03whlxai5sv26x4spfibjdvc3g9gd8z3a3mv"))

(define rust-wasmparser-0.244.0
  (crate-source "wasmparser" "0.244.0"
                "1zi821hrlsxfhn39nqpmgzc0wk7ax3dv6vrs5cw6kb0v5v3hgf27"))

(define rust-wayland-backend-0.3.17
  (crate-source "wayland-backend" "0.3.17"
                "0y50cw56f09cdcsinbbl94naz91xf7iqaj87s4f7py6zmm71pa9q"))

(define rust-wayland-client-0.31.15
  (crate-source "wayland-client" "0.31.15"
                "0ww0d0r6rn2h0sn8ma1f7zvxj40l6930p07j044nvmqshq7nmhz3"))

(define rust-wayland-csd-frame-0.3.0
  (crate-source "wayland-csd-frame" "0.3.0"
                "0zjcmcqprfzx57hlm741n89ssp4sha5yh5cnmbk2agflvclm0p32"))

(define rust-wayland-cursor-0.31.14
  (crate-source "wayland-cursor" "0.31.14"
                "0kdk7xwj465idk54jf1f24024gdp63wyagca68a176xyh23x2lja"))

(define rust-wayland-protocols-0.32.13
  (crate-source "wayland-protocols" "0.32.13"
                "1dn4injzx1lnmacnhl3q60m743lvshxmmy0aabb2xaixvq9wil13"))

(define rust-wayland-protocols-plasma-0.3.12
  (crate-source "wayland-protocols-plasma" "0.3.12"
                "14adi3xgkldbih60705gshlq2lskds5chhsn3znk271cxgqqqv9b"))

(define rust-wayland-protocols-wlr-0.3.12
  (crate-source "wayland-protocols-wlr" "0.3.12"
                "0d424vn2hj27r4gjlshm6hy8fcqysr805jkqdjbwgmrng0pya17b"))

(define rust-wayland-scanner-0.31.11
  (crate-source "wayland-scanner" "0.31.11"
                "1h0al3271l2w124sxlh77s1kmjg0z24ns2mk1vbnfars3d3313ik"))

(define rust-wayland-sys-0.31.11
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "wayland-sys" "0.31.11"
                "1gp3hlkxx13i55lyyi794vnw9a780z3skx0xhj71zr69xwzv5snq"))

(define rust-web-sys-0.3.103
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "web-sys" "0.3.103"
                "0hb1zdnrp99p5r5q66jagsddmwha460yv2wklvzrzk0b3jvdq8l6"))

(define rust-web-sys-0.3.107
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "web-sys" "0.3.107"
                "125b0y934gyfwjkd60wnqjf2irmx250dar6vwinhzv7mdxcpklfp"))

(define rust-web-sys-0.3.99
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "web-sys" "0.3.99"
                "0dilfvl9jnyhi4skl6cry9wc300r693j0w82jjbq8yy3rx0i8qkd"))

(define rust-web-time-1.1.0
  (crate-source "web-time" "1.1.0"
                "1fx05yqx83dhx628wb70fyy10yjfq1jpl20qfqhdkymi13rq0ras"))

(define rust-webp-0.3.1
  (crate-source "webp" "0.3.1"
                "1qbwyf404ac1x9y39z2qyysb0ppzj1mw90x5ysdsbb7lvrm4awf0"))

(define rust-webpki-root-certs-1.0.7
  (crate-source "webpki-root-certs" "1.0.7"
                "0b59x5mzsilk42w59nif3lfhc24pgzb0v35pi6p01qy37z7424gk"))

(define rust-webpki-roots-1.0.12
  (crate-source "webpki-roots" "1.0.12"
                "15qjddsxq07bvzb8456m3r5zazp71slqsb9ck4f73a0n3hqcjrbj"))

(define rust-weezl-0.1.12
  (crate-source "weezl" "0.1.12"
                "122a1dhha6cib5az4ihcqlh60ns2bi6rskdv875p94lbvj6wk2m2"))

(define rust-wgpu-30.0.2
  (crate-source "wgpu" "30.0.2"
                "03l12dlddhb6ykf87pvhdj4bq8f66iswhrhsj83n43i5akbc6vql"))

(define rust-wgpu-core-30.0.2
  (crate-source "wgpu-core" "30.0.2"
                "06igqs7814jm479g5paq4fzvid9a9cl8bdch031hiwlrxsi1srmd"))

(define rust-wgpu-core-deps-windows-linux-android-30.0.2
  (crate-source "wgpu-core-deps-windows-linux-android" "30.0.2"
                "1p1bbx0w9gxd23ih16jnxb7yq0agds749i6c9r2msb1nla7v0c8k"))

(define rust-wgpu-hal-30.0.2
  (crate-source "wgpu-hal" "30.0.2"
                "1zqki18jldyziliiidgs0n44kyla0bhrvc7xm90y2n1n8pz54x55"))

(define rust-wgpu-naga-bridge-30.0.2
  (crate-source "wgpu-naga-bridge" "30.0.2"
                "17w66nvvhx7vp4lz8r97mpxjvwv4xjwd4b4ymi0cvmxad2njx9j4"))

(define rust-wgpu-types-30.0.2
  (crate-source "wgpu-types" "30.0.2"
                "1rjrhq2nf2bskj8aajxg6kq2cwdjmwrkypn2p2gvfnhgsl5yxxm9"))

(define rust-whoami-2.1.3
  (crate-source "whoami" "2.1.3"
                "0b68vl8w5j02mblis170p6b1knsiqzmb40fb2by6zmsmcyn4nv32"))

(define rust-winapi-0.3.9
  (crate-source "winapi" "0.3.9"
                "06gl025x418lchw1wxj64ycr7gha83m44cjr5sarhynd9xkrm0sw"))

(define rust-winapi-i686-pc-windows-gnu-0.4.0
  (crate-source "winapi-i686-pc-windows-gnu" "0.4.0"
                "1dmpa6mvcvzz16zg6d5vrfy4bxgg541wxrcip7cnshi06v38ffxc"))

(define rust-winapi-util-0.1.11
  (crate-source "winapi-util" "0.1.11"
                "08hdl7mkll7pz8whg869h58c1r9y7in0w0pk8fm24qc77k0b39y2"))

(define rust-winapi-x86-64-pc-windows-gnu-0.4.0
  (crate-source "winapi-x86_64-pc-windows-gnu" "0.4.0"
                "0gqq64czqb64kskjryj8isp62m2sgvx25yyj3kpc2myh85w24bki"))

(define rust-windows-0.62.2
  (crate-source "windows" "0.62.2"
                "10457l9ihrbw8j79z2v4plyjxkf6xvb5npd0lqwmkh702gpaszsj"))

(define rust-windows-aarch64-gnullvm-0.48.5
  (crate-source "windows_aarch64_gnullvm" "0.48.5"
                "1n05v7qblg1ci3i567inc7xrkmywczxrs1z3lj3rkkxw18py6f1b"))

(define rust-windows-aarch64-gnullvm-0.52.6
  (crate-source "windows_aarch64_gnullvm" "0.52.6"
                "1lrcq38cr2arvmz19v32qaggvj8bh1640mdm9c2fr877h0hn591j"))

(define rust-windows-aarch64-gnullvm-0.53.1
  (crate-source "windows_aarch64_gnullvm" "0.53.1"
                "0lqvdm510mka9w26vmga7hbkmrw9glzc90l4gya5qbxlm1pl3n59"))

(define rust-windows-aarch64-msvc-0.48.5
  (crate-source "windows_aarch64_msvc" "0.48.5"
                "1g5l4ry968p73g6bg6jgyvy9lb8fyhcs54067yzxpcpkf44k2dfw"))

(define rust-windows-aarch64-msvc-0.52.6
  (crate-source "windows_aarch64_msvc" "0.52.6"
                "0sfl0nysnz32yyfh773hpi49b1q700ah6y7sacmjbqjjn5xjmv09"))

(define rust-windows-aarch64-msvc-0.53.1
  (crate-source "windows_aarch64_msvc" "0.53.1"
                "01jh2adlwx043rji888b22whx4bm8alrk3khjpik5xn20kl85mxr"))

(define rust-windows-collections-0.3.2
  (crate-source "windows-collections" "0.3.2"
                "0436rjbkqn3j9m2v2lcmwwk0l3n2r57yvqb7fcy4m8d8y5ddkci3"))

(define rust-windows-core-0.62.2
  (crate-source "windows-core" "0.62.2"
                "1swxpv1a8qvn3bkxv8cn663238h2jccq35ff3nsj61jdsca3ms5q"))

(define rust-windows-future-0.3.2
  (crate-source "windows-future" "0.3.2"
                "1jq5qs2dwzf6rl60f8gr49z2mifxsrdh4y4yfdws467ya41gkmp1"))

(define rust-windows-i686-gnu-0.48.5
  (crate-source "windows_i686_gnu" "0.48.5"
                "0gklnglwd9ilqx7ac3cn8hbhkraqisd0n83jxzf9837nvvkiand7"))

(define rust-windows-i686-gnu-0.52.6
  (crate-source "windows_i686_gnu" "0.52.6"
                "02zspglbykh1jh9pi7gn8g1f97jh1rrccni9ivmrfbl0mgamm6wf"))

(define rust-windows-i686-gnu-0.53.1
  (crate-source "windows_i686_gnu" "0.53.1"
                "18wkcm82ldyg4figcsidzwbg1pqd49jpm98crfz0j7nqd6h6s3ln"))

(define rust-windows-i686-gnullvm-0.52.6
  (crate-source "windows_i686_gnullvm" "0.52.6"
                "0rpdx1537mw6slcpqa0rm3qixmsb79nbhqy5fsm3q2q9ik9m5vhf"))

(define rust-windows-i686-gnullvm-0.53.1
  (crate-source "windows_i686_gnullvm" "0.53.1"
                "030qaxqc4salz6l4immfb6sykc6gmhyir9wzn2w8mxj8038mjwzs"))

(define rust-windows-i686-msvc-0.48.5
  (crate-source "windows_i686_msvc" "0.48.5"
                "01m4rik437dl9rdf0ndnm2syh10hizvq0dajdkv2fjqcywrw4mcg"))

(define rust-windows-i686-msvc-0.52.6
  (crate-source "windows_i686_msvc" "0.52.6"
                "0rkcqmp4zzmfvrrrx01260q3xkpzi6fzi2x2pgdcdry50ny4h294"))

(define rust-windows-i686-msvc-0.53.1
  (crate-source "windows_i686_msvc" "0.53.1"
                "1hi6scw3mn2pbdl30ji5i4y8vvspb9b66l98kkz350pig58wfyhy"))

(define rust-windows-implement-0.60.2
  (crate-source "windows-implement" "0.60.2"
                "1psxhmklzcf3wjs4b8qb42qb6znvc142cb5pa74rsyxm1822wgh5"))

(define rust-windows-interface-0.59.3
  (crate-source "windows-interface" "0.59.3"
                "0n73cwrn4247d0axrk7gjp08p34x1723483jxjxjdfkh4m56qc9z"))

(define rust-windows-link-0.100.0
  (crate-source "windows-link" "0.100.0"
                "05blgwy6jw9q0nqqb6sygphkpaqb03yc6l2c2jq5i277gxydwfcv"))

(define rust-windows-link-0.101.0
  (crate-source "windows-link" "0.101.0"
                "1r5w8y4aj42j1ikqw3axgxsgmmgqx9irl1k55g3418jkmqm7prgl"))

(define rust-windows-link-0.2.1
  (crate-source "windows-link" "0.2.1"
                "1rag186yfr3xx7piv5rg8b6im2dwcf8zldiflvb22xbzwli5507h"))

(define rust-windows-numerics-0.3.1
  (crate-source "windows-numerics" "0.3.1"
                "09hgbg8pf89r4090yyhh9q29ppi7yyxkgmga9ascshy19a240bkf"))

(define rust-windows-registry-0.6.1
  (crate-source "windows-registry" "0.6.1"
                "082p7l615qk8a4g8g15yipc5lghga6cgfhm74wm7zknwzgvjnx82"))

(define rust-windows-result-0.4.1
  (crate-source "windows-result" "0.4.1"
                "1d9yhmrmmfqh56zlj751s5wfm9a2aa7az9rd7nn5027nxa4zm0bp"))

(define rust-windows-strings-0.5.1
  (crate-source "windows-strings" "0.5.1"
                "14bhng9jqv4fyl7lqjz3az7vzh8pw0w4am49fsqgcz67d67x0dvq"))

(define rust-windows-sys-0.101.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.101.0"
                "0b01sbrijg62hhmnpxiv8c35n24k1n7pbxipfk4691j5bygxzlpf"))

(define rust-windows-sys-0.48.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.48.0"
                "1aan23v5gs7gya1lc46hqn9mdh8yph3fhxmhxlw36pn6pqc28zb7"))

(define rust-windows-sys-0.52.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.52.0"
                "0gd3v4ji88490zgb6b5mq5zgbvwv7zx1ibn8v3x83rwcdbryaar8"))

(define rust-windows-sys-0.59.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.59.0"
                "0fw5672ziw8b3zpmnbp9pdv1famk74f1l9fcbc3zsrzdg56vqf0y"))

(define rust-windows-sys-0.60.2
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.60.2"
                "1jrbc615ihqnhjhxplr2kw7rasrskv9wj3lr80hgfd42sbj01xgj"))

(define rust-windows-sys-0.61.2
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "windows-sys" "0.61.2"
                "1z7k3y9b6b5h52kid57lvmvm05362zv1v8w0gc7xyv5xphlp44xf"))

(define rust-windows-targets-0.48.5
  (crate-source "windows-targets" "0.48.5"
                "034ljxqshifs1lan89xwpcy1hp0lhdh4b5n0d2z4fwjx2piacbws"))

(define rust-windows-targets-0.52.6
  (crate-source "windows-targets" "0.52.6"
                "0wwrx625nwlfp7k93r2rra568gad1mwd888h1jwnl0vfg5r4ywlv"))

(define rust-windows-targets-0.53.5
  (crate-source "windows-targets" "0.53.5"
                "1wv9j2gv3l6wj3gkw5j1kr6ymb5q6dfc42yvydjhv3mqa7szjia9"))

(define rust-windows-threading-0.2.1
  (crate-source "windows-threading" "0.2.1"
                "0dsvsy33vxs0153z4n39sqkzx382cjjkrd46rb3z3zfak5dvsj9r"))

(define rust-windows-version-0.1.7
  (crate-source "windows-version" "0.1.7"
                "0c9nnqpcq770977k77mw1p66gpw45khwhqkjdcrd1f89l4fhl1p4"))

(define rust-windows-x86-64-gnu-0.48.5
  (crate-source "windows_x86_64_gnu" "0.48.5"
                "13kiqqcvz2vnyxzydjh73hwgigsdr2z1xpzx313kxll34nyhmm2k"))

(define rust-windows-x86-64-gnu-0.52.6
  (crate-source "windows_x86_64_gnu" "0.52.6"
                "0y0sifqcb56a56mvn7xjgs8g43p33mfqkd8wj1yhrgxzma05qyhl"))

(define rust-windows-x86-64-gnu-0.53.1
  (crate-source "windows_x86_64_gnu" "0.53.1"
                "16d4yiysmfdlsrghndr97y57gh3kljkwhfdbcs05m1jasz6l4f4w"))

(define rust-windows-x86-64-gnullvm-0.48.5
  (crate-source "windows_x86_64_gnullvm" "0.48.5"
                "1k24810wfbgz8k48c2yknqjmiigmql6kk3knmddkv8k8g1v54yqb"))

(define rust-windows-x86-64-gnullvm-0.52.6
  (crate-source "windows_x86_64_gnullvm" "0.52.6"
                "03gda7zjx1qh8k9nnlgb7m3w3s1xkysg55hkd1wjch8pqhyv5m94"))

(define rust-windows-x86-64-gnullvm-0.53.1
  (crate-source "windows_x86_64_gnullvm" "0.53.1"
                "1qbspgv4g3q0vygkg8rnql5c6z3caqv38japiynyivh75ng1gyhg"))

(define rust-windows-x86-64-msvc-0.48.5
  (crate-source "windows_x86_64_msvc" "0.48.5"
                "0f4mdp895kkjh9zv8dxvn4pc10xr7839lf5pa9l0193i2pkgr57d"))

(define rust-windows-x86-64-msvc-0.52.6
  (crate-source "windows_x86_64_msvc" "0.52.6"
                "1v7rb5cibyzx8vak29pdrk8nx9hycsjs4w0jgms08qk49jl6v7sq"))

(define rust-windows-x86-64-msvc-0.53.1
  (crate-source "windows_x86_64_msvc" "0.53.1"
                "0l6npq76vlq4ksn4bwsncpr8508mk0gmznm6wnhjg95d19gzzfyn"))

(define rust-winit-0.30.13
  (crate-source "winit" "0.30.13"
                "13cpylyvdl066fivncw96pn29y15rhzlqba73sym10wziajmyxd6"))

(define rust-winnow-0.7.15
  (crate-source "winnow" "0.7.15"
                "0i9rkl2rqpbnnxlgs20gmkj3nd0b2k8q55mjmpc2ybb84xwxjyfz"))

(define rust-winnow-1.0.3
  (crate-source "winnow" "1.0.3"
                "1wajycd3krn6h699vydjv7hm0ll5l31p899qzpk59y2is74y34h5"))

(define rust-winnow-1.0.4
  (crate-source "winnow" "1.0.4"
                "10fzxipa7lx16172p3aca9j60hzbqgjki2f95kqksd5qywcp7f93"))

(define rust-winnow-1.0.5
  (crate-source "winnow" "1.0.5"
                "1vvs4zmisyxxp1igpjpi87z26d6wl3q98shcvx68gazhklcr6fwc"))

(define rust-wit-bindgen-0.51.0
  (crate-source "wit-bindgen" "0.51.0"
                "19fazgch8sq5cvjv3ynhhfh5d5x08jq2pkw8jfb05vbcyqcr496p"))

(define rust-wit-bindgen-0.57.1
  (crate-source "wit-bindgen" "0.57.1"
                "0vjk2jb593ri9k1aq4iqs2si9mrw5q46wxnn78im7hm7hx799gqy"))

(define rust-wit-bindgen-core-0.51.0
  (crate-source "wit-bindgen-core" "0.51.0"
                "1p2jszqsqbx8k7y8nwvxg65wqzxjm048ba5phaq8r9iy9ildwqga"))

(define rust-wit-bindgen-rust-0.51.0
  (crate-source "wit-bindgen-rust" "0.51.0"
                "08bzn5fsvkb9x9wyvyx98qglknj2075xk1n7c5jxv15jykh6didp"))

(define rust-wit-bindgen-rust-macro-0.51.0
  (crate-source "wit-bindgen-rust-macro" "0.51.0"
                "0ymizapzv2id89igxsz2n587y2hlfypf6n8kyp68x976fzyrn3qc"))

(define rust-wit-component-0.244.0
  (crate-source "wit-component" "0.244.0"
                "1clwxgsgdns3zj2fqnrjcp8y5gazwfa1k0sy5cbk0fsmx4hflrlx"))

(define rust-wit-parser-0.244.0
  (crate-source "wit-parser" "0.244.0"
                "0dm7avvdxryxd5b02l0g5h6933z1cw5z0d4wynvq2cywq55srj7c"))

(define rust-wl-clipboard-rs-0.9.5
  (crate-source "wl-clipboard-rs" "0.9.5"
                "0j38mackj73qzdvvzk3y1csq6awvy8baqj3lg97qdpmgp31pm74m"))

(define rust-writeable-0.6.3
  (crate-source "writeable" "0.6.3"
                "1i54d13h9bpap2hf13xcry1s4lxh7ap3923g8f3c0grd7c9fbyhz"))

(define rust-writeable-0.6.4
  (crate-source "writeable" "0.6.4"
                "1p3r4s4wbf3dksfpj3xyrn7id5p0f7r74mj6qx6ngjfd6cm2vn1s"))

(define rust-wyz-0.5.1
  (crate-source "wyz" "0.5.1"
                "1vdrfy7i2bznnzjdl9vvrzljvs4s3qm8bnlgqwln6a941gy61wq5"))

(define rust-x11-dl-2.21.0
  (crate-source "x11-dl" "2.21.0"
                "0vsiq62xpcfm0kn9zjw5c9iycvccxl22jya8wnk18lyxzqj5jwrq"))

(define rust-x11rb-0.13.2
  (crate-source "x11rb" "0.13.2"
                "053lvnaw9ycbl791mgwly2hw27q6vqgzrb1y5kz1as52wmdsm4wr"))

(define rust-x11rb-protocol-0.13.2
  (crate-source "x11rb-protocol" "0.13.2"
                "1g81cznbyn522b0fbis0i44wh3adad2vhsz5pzf99waf3sbc4vza"))

(define rust-x509-parser-0.18.1
  (crate-source "x509-parser" "0.18.1"
                "00jj31m702vxas7xs0vjn2863y7k4kp266w5q1ms0z85rrqhyfyl"))

(define rust-xcursor-0.3.12
  (crate-source "xcursor" "0.3.12"
                "1b4s2ydd2l7a2n4c60lhzip6dbzx4sygjdwvvkkh41ac4y6nwfh8"))

(define rust-xdg-home-1.3.0
  (crate-source "xdg-home" "1.3.0"
                "1xm122zz0wjc8p8cmchij0j9nw34hwncb39jc7dc0mgvb2rdl77c"))

(define rust-xkbcommon-dl-0.4.2
  (crate-source "xkbcommon-dl" "0.4.2"
                "1iai0r3b5skd9vbr8z5b0qixiz8jblzfm778ddm8ba596a0dwffh"))

(define rust-xkeysym-0.2.1
  (crate-source "xkeysym" "0.2.1"
                "0mksx670cszyd7jln6s7dhkw11hdfv7blwwr3isq98k22ljh1k5r"))

(define rust-xml-rs-0.8.29
  (crate-source "xml-rs" "0.8.29"
                "19y8s93sh2dx21bqlpagkixld2c66f3rln0j9k4k7zqxxnrgjl74"))

(define rust-y4m-0.8.0
  (crate-source "y4m" "0.8.0"
                "0j24y2zf60lpxwd7kyg737hqfyqx16y32s0fjyi6fax6w4hlnnks"))

(define rust-yansi-1.0.1
  (crate-source "yansi" "1.0.1"
                "0jdh55jyv0dpd38ij4qh60zglbw9aa8wafqai6m0wa7xaxk3mrfg"))

(define rust-yasna-0.6.0
  (crate-source "yasna" "0.6.0"
                "10l2y33yga5f05lhppmwg67fl72dsvj46s57wb44v6rbhmg7dxmm"))

(define rust-yoke-0.8.2
  (crate-source "yoke" "0.8.2"
                "1jprcs7a98a5whvfs6r3jvfh1nnfp6zyijl7y4ywmn88lzywbs5b"))

(define rust-yoke-0.8.3
  (crate-source "yoke" "0.8.3"
                "1xgyj6c2lxj2bp891ynmhws87c6z7yyv2li1v0ss9di40hxf57vh"))

(define rust-yoke-0.8.4
  (crate-source "yoke" "0.8.4"
                "1cs06ci8h7pdhr3wzwrnslmc0cb9fhd571awsbdvf063yvyg6zj1"))

(define rust-yoke-derive-0.8.2
  (crate-source "yoke-derive" "0.8.2"
                "13l5y5sz4lqm7rmyakjbh6vwgikxiql51xfff9hq2j485hk4r16y"))

(define rust-yoke-derive-0.8.4
  (crate-source "yoke-derive" "0.8.4"
                "0wbdvvdv9birwxrr9ynxj0k7as0f0ci7ihhck34yi09nvgibv3pc"))

(define rust-zbus-4.4.0
  (crate-source "zbus" "4.4.0"
                "09f7916lp7haxv1y5zgcg99ny15whi6dn3waf1afcafxx8mh35xv"))

(define rust-zbus-5.18.0
  (crate-source "zbus" "5.18.0"
                "12p9swv45ja31c18a65vkd4a9rr1xbm7cyvi73kkjq39vihgn67y"))

(define rust-zbus-6.8.0
  (crate-source "zbus" "6.8.0"
                "10lq373v0mi1f2r0az2i0sc4hs7f4qsa3c2bsq7jh8zxckmxmvws"))

(define rust-zbus-macros-4.4.0
  (crate-source "zbus_macros" "4.4.0"
                "0glqn6ddgv4ra734p343a41rrxb0phy1v13dljzhpsc1f10bjz96"))

(define rust-zbus-macros-5.18.0
  (crate-source "zbus_macros" "5.18.0"
                "068ix4mznsnwp3r63c5f0gnqxl0j9qvdyc0s5922ppwjxl5li5py"))

(define rust-zbus-macros-6.8.0
  (crate-source "zbus_macros" "6.8.0"
                "1s5ri3qgvc3pxzj361ns27nq9dq4zbhcr429z8173w0xvjfhbyhx"))

(define rust-zbus-names-3.0.0
  (crate-source "zbus_names" "3.0.0"
                "0v1f0ajwafj47bf11yp0xdgp26r93lslr9nb2v6624h2gppiz6sb"))

(define rust-zbus-names-4.3.4
  (crate-source "zbus_names" "4.3.4"
                "0kk250s3x1fxpz9fvhdr64ydbacpn8ah23hy021yhlzzlfs8igyq"))

(define rust-zbus-utils-6.2.0
  (crate-source "zbus_utils" "6.2.0"
                "1ikgv1jkjgkx03h7nbznrvxb87n9m85hvgsxd7k3m7asg1s0f63v"))

(define rust-zcheapstr-1.4.0
  (crate-source "zcheapstr" "1.4.0"
                "01q9pmgvra3m4l4cawnlzc3431qvyrn6xf4p64y80pdpciqlx8rd"))

(define rust-zerocopy-0.8.50
  (crate-source "zerocopy" "0.8.50"
                "1laahnfxs4qyfb1fdf5nbb2qfshi72b1hbi0ffp2zy2m1r7ms1iv"))

(define rust-zerocopy-0.8.55
  (crate-source "zerocopy" "0.8.55"
                "1swncvj53zi9yr08b9ddhfrcmlrmh6ijxzxcr3p6w3qlgg6hb8dm"))

(define rust-zerocopy-0.8.56
  (crate-source "zerocopy" "0.8.56"
                "1svmifchgdk0sm7v24lfwhhxis57gwa2lg21ingmmd5dhgjn8rsm"))

(define rust-zerocopy-0.8.66
  (crate-source "zerocopy" "0.8.66"
                "0apldxqs5yj8qq99ldlsb8cbfjix9f2n1bq8qb38rz0lxrmaia6b"))

(define rust-zerocopy-derive-0.8.50
  (crate-source "zerocopy-derive" "0.8.50"
                "0fdnr9qslx1hbn2i9rsvy9s95mychfy2vj90ajsjm2basccinqqb"))

(define rust-zerocopy-derive-0.8.55
  (crate-source "zerocopy-derive" "0.8.55"
                "1sr8w9zc62lxmw7v6n89nxvqlki48b0nyfpyri6dd367f3xpds8g"))

(define rust-zerocopy-derive-0.8.56
  (crate-source "zerocopy-derive" "0.8.56"
                "1hfz1hfxj86y1sgyia8gbisny9bl9bwlbahg4jypjmsp43y45azj"))

(define rust-zerocopy-derive-0.8.66
  (crate-source "zerocopy-derive" "0.8.66"
                "152zqmh8f9dw9r8aifajs9q24i3pz4108ybj8p5wzcyfjqxwm6zq"))

(define rust-zerofrom-0.1.8
  (crate-source "zerofrom" "0.1.8"
                "0wjjdj7gdmd0iq91gzkxl7dlv0nhkk80l4bmdpzh3a1yh48mmh0f"))

(define rust-zerofrom-derive-0.1.7
  (crate-source "zerofrom-derive" "0.1.7"
                "18c4wsnznhdxx6m80piil1lbyszdiwsshgjrybqcm4b6qic22lqi"))

(define rust-zerofrom-derive-0.1.8
  (crate-source "zerofrom-derive" "0.1.8"
                "0jhdy4p9c6ja3dynsdck14g2iilq8ai5ch6nsi455x67ys1lcnzp"))

(define rust-zeroize-1.8.2
  (crate-source "zeroize" "1.8.2"
                "1l48zxgcv34d7kjskr610zqsm6j2b4fcr2vfh9jm9j1jgvk58wdr"))

(define rust-zeroize-1.9.0
  (crate-source "zeroize" "1.9.0"
                "0kpnij2v1ig6g2mhc0bnci0lrdfdhiq40afbc0fahajqc9jiag71"))

(define rust-zeroize-1.9.2
  (crate-source "zeroize" "1.9.2"
                "1an5zxp4cnc9gz1zyygxylndsmvmkzagqjndlkma3aq5925gzk45"))

(define rust-zeroize-derive-1.5.0
  (crate-source "zeroize_derive" "1.5.0"
                "0a7kq8srk81pn23xqn7c9jw1jpnfy41ffn802x1zrqqgpdf6al1w"))

(define rust-zerotrie-0.2.4
  (crate-source "zerotrie" "0.2.4"
                "1gr0pkcn3qsr6in6iixqyp0vbzwf2j1jzyvh7yl2yydh3p9m548g"))

(define rust-zerotrie-0.2.5
  (crate-source "zerotrie" "0.2.5"
                "0gss16krjzk22m57dz5hkdjg99ibj6pa41qr68na7w1jpp1nk8jf"))

(define rust-zerovec-0.11.6
  (crate-source "zerovec" "0.11.6"
                "0fdjsy6b31q9i0d73sl7xjd12xadbwi45lkpfgqnmasrqg5i3ych"))

(define rust-zerovec-0.11.9
  (crate-source "zerovec" "0.11.9"
                "0h3amsfmvqx93grkpy576z5r7nwfxx9bvvd8gq66g8g9rycjg2pm"))

(define rust-zerovec-derive-0.11.3
  (crate-source "zerovec-derive" "0.11.3"
                "0m85qj92mmfvhjra6ziqky5b1p4kcmp5069k7kfadp5hr8jw8pb2"))

(define rust-zerovec-derive-0.11.7
  (crate-source "zerovec-derive" "0.11.7"
                "0ypr1gq2nvb4mvwawcgyknbn408dsjcy3qhsrllxjf3pykdksx63"))

(define rust-zlib-rs-0.6.9
  (crate-source "zlib-rs" "0.6.9"
                "1b2885zgfabfsn9i8xs9fh9j3l18w85h6wfk6kfxjxnpjn4r2xma"))

(define rust-zmij-1.0.21
  (crate-source "zmij" "1.0.21"
                "1amb5i6gz7yjb0dnmz5y669674pqmwbj44p4yfxfv2ncgvk8x15q"))

(define rust-zmij-1.0.23
  (crate-source "zmij" "1.0.23"
                "06zwri21nnrl34rwinmvbciap8yk1mrl8qfg9pff7lgspc56sri9"))

(define rust-zocket-0.2.1
  (crate-source "zocket" "0.2.1"
                "1haca5f1lml1fbngl9maw0r4idfczsbgbii6d902b51rgaxi242w"))

(define rust-zruntime-0.2.5
  (crate-source "zruntime" "0.2.5"
                "08zb934fpy3vyhk80rmi79jm2cvl2mr5d6l39dgjknz1v1yndh28"))

(define rust-zune-core-0.5.1
  (crate-source "zune-core" "0.5.1"
                "1ya0zdqxlr5v57791j7bvm408ri2cfx81a4v6z85f560yw3hi2nb"))

(define rust-zune-core-0.5.5
  (crate-source "zune-core" "0.5.5"
                "0ls4vbhrpxjpsz20d6wi0p1mc5g9004dpqxs773jns8wdzyya51m"))

(define rust-zune-inflate-0.2.54
  (crate-source "zune-inflate" "0.2.54"
                "00kg24jh3zqa3i6rg6yksnb71bch9yi1casqydl00s7nw8pk7avk"))

(define rust-zune-jpeg-0.5.15
  (crate-source "zune-jpeg" "0.5.15"
                "15kjpn6pywxlwb8w5irfd68x31wi3mb4y1da8bqh7havh5drvg17"))

(define rust-zune-jpeg-0.5.17
  (crate-source "zune-jpeg" "0.5.17"
                "0rci90a30s0j2rmdbpi35fka6h1aywgy8iss53dgch131bjcxcbf"))

(define rust-zvariant-4.2.0
  (crate-source "zvariant" "4.2.0"
                "1zl1ika7zd9bxkd0bqc78h9bykvk6xc98965iz1p3i51p452k110"))

(define rust-zvariant-5.13.1
  (crate-source "zvariant" "5.13.1"
                "04a9r40d5vd4q6gaww8bynjrnk7mmam4bzvg8mm7h1x9saya1qmy"))

(define rust-zvariant-derive-4.2.0
  (crate-source "zvariant_derive" "4.2.0"
                "0jf408h0s83krxwm7wl62fnssin1kcklmb1bcn83ls6sddabmqkk"))

(define rust-zvariant-derive-5.13.1
  (crate-source "zvariant_derive" "5.13.1"
                "04iywbj0dg5v6iapb6vqiwz3mj67753kzzhbfyb0fy0qd8hhi9rq"))

(define rust-zvariant-utils-2.1.0
  (crate-source "zvariant_utils" "2.1.0"
                "0h43h3jcw8rmjr390rdqnhkb9nn3913pgkvb75am1frxrkvwy6y5"))

(define rust-zvariant-utils-3.5.0
  (crate-source "zvariant_utils" "3.5.0"
                "1iy79yppaqsw0pjb8q7b36vivw7qsc1b4n0jg9090lmlz61r7jwh"))




;; Updating or new rust packages can be done with the following command, which
;; will update the rust-crates.scm file with the new dependencies.
;; rm -f Cargo.lock
;; cargo build
;; guix import  -i src/lotus-rde/packages/rust-crates.scm crate -f ../rust-usrhttpd/Cargo.lock   rust-usrhttpd
;;


(define-cargo-inputs
 lookup-cargo-inputs
 (euphonica =>
            (list rust-adler2-2.0.1
                  rust-ahash-0.8.12
                  rust-aho-corasick-1.1.4
                  rust-aligned-0.4.3
                  rust-aligned-vec-0.6.4
                  rust-allocator-api2-0.2.21
                  rust-android-system-properties-0.1.5
                  rust-annotate-snippets-0.11.5
                  rust-anstyle-1.0.14
                  rust-anyhow-1.0.104
                  rust-arbitrary-1.4.2
                  rust-arg-enum-proc-macro-0.3.4
                  rust-arrayvec-0.7.8
                  rust-as-slice-0.2.1
                  rust-ashpd-0.10.3
                  rust-async-broadcast-0.7.2
                  rust-async-channel-2.5.0
                  rust-async-executor-1.14.0
                  rust-async-fs-2.2.0
                  rust-async-io-2.6.0
                  rust-async-lock-3.4.2
                  rust-async-process-2.5.0
                  rust-async-recursion-1.1.1
                  rust-async-signal-0.2.14
                  rust-async-task-4.7.1
                  rust-async-trait-0.1.91
                  rust-asyncified-0.6.2
                  rust-atomic-waker-1.1.2
                  rust-auto-palette-0.6.0
                  rust-autocfg-1.5.1
                  rust-av-scenechange-0.14.1
                  rust-av1-grain-0.2.5
                  rust-avif-serialize-0.8.9
                  rust-base64-0.22.1
                  rust-bindgen-0.72.1
                  rust-bit-field-0.10.3
                  rust-bitflags-2.13.1
                  rust-bitstream-io-4.10.0
                  rust-bitvec-1.1.1
                  rust-block-0.1.6
                  rust-block-buffer-0.10.4
                  rust-blocking-1.6.2
                  rust-bson-3.1.0
                  rust-bufstream-0.1.4
                  rust-built-0.8.1
                  rust-bumpalo-3.20.3
                  rust-bytemuck-1.25.2
                  rust-byteorder-1.5.0
                  rust-byteorder-lite-0.1.0
                  rust-bytes-1.12.1
                  rust-cairo-rs-0.22.0
                  rust-cairo-sys-rs-0.22.0
                  rust-cc-1.4.0
                  rust-cexpr-0.6.0
                  rust-cfg-expr-0.20.8
                  rust-cfg-if-1.0.4
                  rust-cfg-aliases-0.2.2
                  rust-chacha20-0.10.1
                  rust-chrono-0.4.45
                  rust-clang-sys-1.8.1
                  rust-color-quant-1.1.0
                  rust-colorutils-rs-0.7.6
                  rust-concurrent-queue-2.5.0
                  rust-cookie-factory-0.3.3
                  rust-core-foundation-0.9.4
                  rust-core-foundation-0.10.1
                  rust-core-foundation-sys-0.8.7
                  rust-cpufeatures-0.2.17
                  rust-cpufeatures-0.3.0
                  rust-crc32fast-1.5.0
                  rust-crossbeam-deque-0.8.7
                  rust-crossbeam-epoch-0.9.20
                  rust-crossbeam-utils-0.8.22
                  rust-crunchy-0.2.4
                  rust-crypto-common-0.1.7
                  rust-deranged-0.5.8
                  rust-derivative-2.2.0
                  rust-digest-0.10.7
                  rust-dirs-4.0.0
                  rust-dirs-sys-0.3.7
                  rust-displaydoc-0.2.6
                  rust-duplicate-2.0.1
                  rust-either-1.17.0
                  rust-encoding-rs-0.8.35
                  rust-endi-1.1.1
                  rust-enumflags2-0.7.12
                  rust-enumflags2-derive-0.7.12
                  rust-equator-0.4.2
                  rust-equator-macro-0.4.2
                  rust-equivalent-1.0.2
                  rust-errno-0.3.14
                  rust-erydanos-0.2.18
                  rust-event-listener-5.4.1
                  rust-event-listener-strategy-0.5.4
                  rust-exr-1.74.2
                  rust-fallible-iterator-0.3.0
                  rust-fallible-streaming-iterator-0.1.9
                  rust-fastrand-2.5.0
                  rust-fax-0.2.7
                  rust-fdeflate-0.3.7
                  rust-field-offset-0.3.6
                  rust-find-msvc-tools-0.1.9
                  rust-flate2-1.1.9
                  rust-float-cmp-0.8.0
                  rust-fnv-1.0.7
                  rust-foldhash-0.1.5
                  rust-foldhash-0.2.0
                  rust-foreign-types-0.3.2
                  rust-foreign-types-shared-0.1.1
                  rust-form-urlencoded-1.2.2
                  rust-funty-2.0.0
                  rust-futures-0.3.33
                  rust-futures-channel-0.3.33
                  rust-futures-core-0.3.33
                  rust-futures-executor-0.3.33
                  rust-futures-io-0.3.33
                  rust-futures-lite-2.6.1
                  rust-futures-macro-0.3.33
                  rust-futures-sink-0.3.33
                  rust-futures-task-0.3.33
                  rust-futures-util-0.3.33
                  rust-fxhash-0.2.1
                  rust-gdk-pixbuf-0.22.0
                  rust-gdk-pixbuf-sys-0.22.0
                  rust-gdk4-0.11.4
                  rust-gdk4-sys-0.11.4
                  rust-generic-array-0.14.7
                  rust-getrandom-0.2.17
                  rust-getrandom-0.3.4
                  rust-getrandom-0.4.3
                  rust-gettext-rs-0.7.7
                  rust-gettext-sys-0.26.0
                  rust-gif-0.14.2
                  rust-gio-0.22.8
                  rust-gio-sys-0.22.8
                  rust-glib-0.22.8
                  rust-glib-macros-0.22.6
                  rust-glib-sys-0.22.8
                  rust-glob-0.3.4
                  rust-gobject-sys-0.22.6
                  rust-graphene-rs-0.22.8
                  rust-graphene-sys-0.22.8
                  rust-gsk4-0.11.4
                  rust-gsk4-sys-0.11.4
                  rust-gtk4-0.11.4
                  rust-gtk4-macros-0.11.4
                  rust-gtk4-sys-0.11.4
                  rust-h2-0.4.15
                  rust-half-2.7.1
                  rust-hashbrown-0.15.5
                  rust-hashbrown-0.16.1
                  rust-hashbrown-0.17.1
                  rust-hashlink-0.10.0
                  rust-heck-0.5.0
                  rust-hermit-abi-0.5.2
                  rust-hex-0.4.3
                  rust-hsl-0.1.1
                  rust-http-1.4.2
                  rust-http-body-1.1.0
                  rust-http-body-util-0.1.4
                  rust-httparse-1.10.1
                  rust-hyper-1.11.0
                  rust-hyper-rustls-0.27.9
                  rust-hyper-tls-0.6.0
                  rust-hyper-util-0.1.20
                  rust-iana-time-zone-0.1.65
                  rust-iana-time-zone-haiku-0.1.2
                  rust-icu-collections-2.2.0
                  rust-icu-locale-core-2.2.0
                  rust-icu-normalizer-2.2.0
                  rust-icu-normalizer-data-2.2.0
                  rust-icu-properties-2.2.0
                  rust-icu-properties-data-2.2.0
                  rust-icu-provider-2.2.0
                  rust-idna-1.1.0
                  rust-idna-adapter-1.2.2
                  rust-image-0.25.10
                  rust-image-webp-0.2.4
                  rust-imgref-1.12.2
                  rust-indexmap-2.14.0
                  rust-interpolate-name-0.2.4
                  rust-ipnet-2.12.0
                  rust-is-docker-0.2.0
                  rust-is-wsl-0.4.0
                  rust-itertools-0.13.0
                  rust-itertools-0.14.0
                  rust-itoa-1.0.18
                  rust-jobserver-0.1.35
                  rust-js-sys-0.3.103
                  rust-lazy-static-1.5.0
                  rust-lebe-0.5.3
                  rust-libadwaita-0.9.2
                  rust-libadwaita-sys-0.9.2
                  rust-libblur-0.14.10
                  rust-libc-0.2.189
                  rust-libfuzzer-sys-0.4.13
                  rust-libloading-0.8.9
                  rust-libm-0.2.16
                  rust-libredox-0.1.18
                  rust-libsecret-0.9.0
                  rust-libsecret-sys-0.9.0
                  rust-libspa-0.10.0
                  rust-libspa-sys-0.10.0
                  rust-libsqlite3-sys-0.35.0
                  rust-libwebp-sys-0.9.6
                  rust-linux-raw-sys-0.12.1
                  rust-litemap-0.8.2
                  rust-locale-config-0.3.0
                  rust-lock-api-0.4.14
                  rust-log-0.4.33
                  rust-loop9-0.1.5
                  rust-lru-0.16.4
                  rust-lucene-query-builder-0.3.0
                  rust-lucene-query-builder-rs-derive-0.3.0
                  rust-malloc-buf-0.0.6
                  rust-maybe-async-0.2.11
                  rust-maybe-rayon-0.1.1
                  rust-memchr-2.8.3
                  rust-memoffset-0.9.1
                  rust-microfft-0.4.0
                  rust-mime-0.3.17
                  rust-minimal-lexical-0.2.1
                  rust-miniz-oxide-0.8.9
                  rust-mio-1.2.2
                  rust-moxcms-0.8.1
                  rust-mpd-0.1.0.218e1af
                  rust-mpris-server-0.8.1
                  rust-musicbrainz-rs-0.12.0
                  rust-native-tls-0.2.18
                  rust-new-debug-unreachable-1.0.6
                  rust-nix-0.29.0
                  rust-no-std-io2-0.9.4
                  rust-nohash-hasher-0.2.0
                  rust-nom-7.1.3
                  rust-nom-8.0.0
                  rust-noop-proc-macro-0.3.0
                  rust-num-bigint-0.4.8
                  rust-num-complex-0.4.6
                  rust-num-conv-0.2.2
                  rust-num-derive-0.4.2
                  rust-num-integer-0.1.46
                  rust-num-rational-0.4.2
                  rust-num-traits-0.2.19
                  rust-num-threads-0.1.7
                  rust-objc-0.2.7
                  rust-objc-foundation-0.1.1
                  rust-objc-id-0.1.1
                  rust-once-cell-1.21.4
                  rust-oneshot-0.1.13
                  rust-open-5.4.0
                  rust-openssl-0.10.81
                  rust-openssl-macros-0.1.1
                  rust-openssl-probe-0.2.1
                  rust-openssl-sys-0.9.117
                  rust-ordered-stream-0.2.0
                  rust-pango-0.22.8
                  rust-pango-sys-0.22.0
                  rust-parking-2.2.1
                  rust-parking-lot-0.12.5
                  rust-parking-lot-core-0.9.12
                  rust-paste-1.0.15
                  rust-pastey-0.1.1
                  rust-percent-encoding-2.3.2
                  rust-pin-project-lite-0.2.17
                  rust-piper-0.2.5
                  rust-pipewire-0.10.0
                  rust-pipewire-sys-0.10.0
                  rust-pkg-config-0.3.33
                  rust-png-0.18.1
                  rust-polling-3.11.0
                  rust-potential-utf-0.1.5
                  rust-powerfmt-0.2.0
                  rust-ppv-lite86-0.2.21
                  rust-proc-macro-crate-3.5.0
                  rust-proc-macro2-1.0.107
                  rust-proc-macro2-diagnostics-0.10.1
                  rust-profiling-1.0.18
                  rust-profiling-procmacros-1.0.18
                  rust-pulp-0.22.3
                  rust-pulp-wasm-simd-flag-0.1.1
                  rust-pxfm-0.1.30
                  rust-qoi-0.4.1
                  rust-quick-error-2.0.1
                  rust-quick-xml-0.41.0
                  rust-quote-1.0.47
                  rust-r-efi-5.3.0
                  rust-r-efi-6.0.0
                  rust-r2d2-0.8.10
                  rust-r2d2-sqlite-0.31.0
                  rust-radium-0.7.0
                  rust-rand-0.8.7
                  rust-rand-0.9.5
                  rust-rand-0.10.2
                  rust-rand-chacha-0.3.1
                  rust-rand-chacha-0.9.0
                  rust-rand-core-0.6.4
                  rust-rand-core-0.9.5
                  rust-rand-core-0.10.1
                  rust-rand-distr-0.5.1
                  rust-rav1e-0.8.1
                  rust-ravif-0.13.0
                  rust-raw-cpuid-11.6.0
                  rust-rayon-1.12.0
                  rust-rayon-core-1.13.0
                  rust-reborrow-0.5.5
                  rust-redox-syscall-0.5.18
                  rust-redox-users-0.4.6
                  rust-regex-1.13.1
                  rust-regex-automata-0.4.16
                  rust-regex-syntax-0.8.11
                  rust-reqwest-0.12.28
                  rust-resolve-path-0.1.0
                  rust-rgb-0.8.53
                  rust-ring-0.17.14
                  rust-ringbuffer-0.15.0
                  rust-rusqlite-0.37.0
                  rust-rustc-hash-2.1.3
                  rust-rustc-version-0.4.1
                  rust-rustix-1.1.4
                  rust-rustls-0.23.42
                  rust-rustls-pki-types-1.15.1
                  rust-rustls-webpki-0.103.13
                  rust-rustversion-1.0.23
                  rust-ryu-1.0.23
                  rust-schannel-0.1.29
                  rust-scheduled-thread-pool-0.2.7
                  rust-scopeguard-1.2.0
                  rust-security-framework-3.7.0
                  rust-security-framework-sys-2.17.0
                  rust-semver-1.0.28
                  rust-serde-1.0.229
                  rust-serde-bytes-0.11.19
                  rust-serde-core-1.0.229
                  rust-serde-derive-1.0.229
                  rust-serde-json-1.0.151
                  rust-serde-repr-0.1.21
                  rust-serde-spanned-1.1.1
                  rust-serde-urlencoded-0.7.1
                  rust-sha1-0.10.7
                  rust-shlex-1.3.0
                  rust-shlex-2.0.1
                  rust-signal-hook-registry-1.4.8
                  rust-simd-adler32-0.3.10
                  rust-simd-helpers-0.1.0
                  rust-simdutf8-0.1.5
                  rust-slab-0.4.12
                  rust-smallvec-1.15.2
                  rust-socket2-0.6.5
                  rust-spectrum-analyzer-0.5.2
                  rust-stable-deref-trait-1.2.1
                  rust-static-assertions-1.1.0
                  rust-strum-0.27.2
                  rust-strum-macros-0.27.2
                  rust-subtle-2.6.1
                  rust-syn-1.0.109
                  rust-syn-2.0.119
                  rust-syn-3.0.3
                  rust-sync-wrapper-1.0.2
                  rust-synstructure-0.13.2
                  rust-system-configuration-0.7.0
                  rust-system-configuration-sys-0.6.0
                  rust-system-deps-7.0.8
                  rust-tap-1.0.1
                  rust-target-lexicon-0.13.5
                  rust-temp-dir-0.1.16
                  rust-tempfile-3.27.0
                  rust-thiserror-1.0.69
                  rust-thiserror-2.0.19
                  rust-thiserror-impl-1.0.69
                  rust-thiserror-impl-2.0.19
                  rust-tiff-0.11.3
                  rust-time-0.3.54
                  rust-time-core-0.1.9
                  rust-time-macros-0.2.32
                  rust-tinystr-0.8.3
                  rust-tokio-1.53.1
                  rust-tokio-native-tls-0.3.1
                  rust-tokio-rustls-0.26.4
                  rust-tokio-util-0.7.19
                  rust-toml-1.1.3+spec-1.1.0
                  rust-toml-datetime-1.1.1+spec-1.1.0
                  rust-toml-edit-0.25.13+spec-1.1.0
                  rust-toml-parser-1.1.2+spec-1.1.0
                  rust-toml-writer-1.1.2+spec-1.1.0
                  rust-tower-0.5.3
                  rust-tower-http-0.6.11
                  rust-tower-layer-0.3.3
                  rust-tower-service-0.3.3
                  rust-tracing-0.1.44
                  rust-tracing-attributes-0.1.31
                  rust-tracing-core-0.1.36
                  rust-trait-variant-0.1.3
                  rust-try-lock-0.2.5
                  rust-typenum-1.20.1
                  rust-uds-windows-1.2.1
                  rust-unicode-ident-1.0.24
                  rust-unicode-width-0.2.2
                  rust-untrusted-0.9.0
                  rust-url-2.5.8
                  rust-urlencoding-2.1.3
                  rust-utf8-iter-1.0.4
                  rust-uuid-1.24.0
                  rust-v-frame-0.3.9
                  rust-vcpkg-0.2.15
                  rust-version-compare-0.2.1
                  rust-version-check-0.9.5
                  rust-want-0.3.1
                  rust-wasi-0.11.1+wasi-snapshot-preview1
                  rust-wasip2-1.0.4+wasi-0.2.12
                  rust-wasm-bindgen-0.2.126
                  rust-wasm-bindgen-futures-0.4.76
                  rust-wasm-bindgen-macro-0.2.126
                  rust-wasm-bindgen-macro-support-0.2.126
                  rust-wasm-bindgen-shared-0.2.126
                  rust-web-sys-0.3.103
                  rust-webp-0.3.1
                  rust-weezl-0.1.12
                  rust-winapi-0.3.9
                  rust-winapi-i686-pc-windows-gnu-0.4.0
                  rust-winapi-x86-64-pc-windows-gnu-0.4.0
                  rust-windows-core-0.62.2
                  rust-windows-implement-0.60.2
                  rust-windows-interface-0.59.3
                  rust-windows-link-0.2.1
                  rust-windows-registry-0.6.1
                  rust-windows-result-0.4.1
                  rust-windows-strings-0.5.1
                  rust-windows-sys-0.52.0
                  rust-windows-sys-0.59.0
                  rust-windows-sys-0.61.2
                  rust-windows-targets-0.52.6
                  rust-windows-aarch64-gnullvm-0.52.6
                  rust-windows-aarch64-msvc-0.52.6
                  rust-windows-i686-gnu-0.52.6
                  rust-windows-i686-gnullvm-0.52.6
                  rust-windows-i686-msvc-0.52.6
                  rust-windows-x86-64-gnu-0.52.6
                  rust-windows-x86-64-gnullvm-0.52.6
                  rust-windows-x86-64-msvc-0.52.6
                  rust-winnow-1.0.4
                  rust-wit-bindgen-0.57.1
                  rust-writeable-0.6.3
                  rust-wyz-0.5.1
                  rust-xdg-home-1.3.0
                  rust-y4m-0.8.0
                  rust-yoke-0.8.3
                  rust-yoke-derive-0.8.2
                  rust-zbus-4.4.0
                  rust-zbus-5.18.0
                  rust-zbus-macros-4.4.0
                  rust-zbus-macros-5.18.0
                  rust-zbus-names-3.0.0
                  rust-zbus-names-4.3.4
                  rust-zerocopy-0.8.55
                  rust-zerocopy-derive-0.8.55
                  rust-zerofrom-0.1.8
                  rust-zerofrom-derive-0.1.7
                  rust-zeroize-1.9.0
                  rust-zerotrie-0.2.4
                  rust-zerovec-0.11.6
                  rust-zerovec-derive-0.11.3
                  rust-zmij-1.0.23
                  rust-zune-core-0.5.1
                  rust-zune-inflate-0.2.54
                  rust-zune-jpeg-0.5.15
                  rust-zvariant-4.2.0
                  rust-zvariant-5.13.1
                  rust-zvariant-derive-4.2.0
                  rust-zvariant-derive-5.13.1
                  rust-zvariant-utils-2.1.0
                  rust-zvariant-utils-3.5.0))
 (rust-cryfs-source =>
                    (list rust-addr2line-0.25.1
                          rust-adler2-2.0.1
                          rust-aead-0.5.2
                          rust-aes-0.8.4
                          rust-aes-gcm-0.10.3
                          rust-ahash-0.7.8
                          rust-aho-corasick-1.1.4
                          rust-alloca-0.4.0
                          rust-allocator-api2-0.2.21
                          rust-android-system-properties-0.1.5
                          rust-anes-0.1.6
                          rust-anstream-1.0.0
                          rust-anstyle-1.0.14
                          rust-anstyle-parse-1.0.0
                          rust-anstyle-query-1.1.5
                          rust-anstyle-wincon-3.0.11
                          rust-anyhow-1.0.102
                          rust-array-init-2.1.0
                          rust-arrayvec-0.7.6
                          rust-assert-cmd-2.2.2
                          rust-async-trait-0.1.89
                          rust-atomic-time-0.2.1
                          rust-atomic-waker-1.1.2
                          rust-autocfg-1.5.1
                          rust-aws-lc-rs-1.17.0
                          rust-aws-lc-sys-0.41.0
                          rust-axum-0.8.9
                          rust-axum-core-0.5.6
                          rust-backtrace-0.3.76
                          rust-base64-0.13.1
                          rust-base64-0.21.7
                          rust-base64-0.22.1
                          rust-binary-layout-4.0.2
                          rust-binrw-0.15.1
                          rust-binrw-derive-0.15.1
                          rust-bitflags-1.3.2
                          rust-bitflags-2.11.1
                          rust-bitvec-1.0.1
                          rust-block-buffer-0.12.0
                          rust-borsh-1.6.1
                          rust-borsh-derive-1.6.1
                          rust-bs58-0.5.1
                          rust-bstr-1.12.1
                          rust-bumpalo-3.20.3
                          rust-byte-unit-5.2.0
                          rust-bytecheck-0.6.12
                          rust-bytecheck-derive-0.6.12
                          rust-bytemuck-1.25.0
                          rust-byteorder-1.5.0
                          rust-bytes-1.11.1
                          rust-cast-0.3.0
                          rust-cc-1.2.63
                          rust-cfg-if-1.0.4
                          rust-cfg-aliases-0.2.1
                          rust-chacha20-0.9.1
                          rust-chacha20-0.10.0
                          rust-chacha20poly1305-0.10.1
                          rust-chrono-0.4.44
                          rust-ciborium-0.2.2
                          rust-ciborium-io-0.2.2
                          rust-ciborium-ll-0.2.2
                          rust-cipher-0.4.4
                          rust-cipher-0.5.2
                          rust-clap-4.6.1
                          rust-clap-logflag-0.3.0
                          rust-clap-builder-4.6.0
                          rust-clap-derive-4.6.1
                          rust-clap-lex-1.1.0
                          rust-cmake-0.1.58
                          rust-cmov-0.5.4
                          rust-cobs-0.3.0
                          rust-color-print-0.3.7
                          rust-color-print-proc-macro-0.3.7
                          rust-colorchoice-1.0.5
                          rust-colored-2.2.0
                          rust-combine-4.6.7
                          rust-command-fds-0.3.3
                          rust-common-macros-0.1.1
                          rust-console-0.16.3
                          rust-console-api-0.9.0
                          rust-console-subscriber-0.5.0
                          rust-const-oid-0.10.2
                          rust-const-panic-0.2.15
                          rust-conv-0.3.3
                          rust-convert-case-0.10.0
                          rust-core-foundation-0.9.4
                          rust-core-foundation-0.10.1
                          rust-core-foundation-sys-0.8.7
                          rust-cpufeatures-0.2.17
                          rust-cpufeatures-0.3.0
                          rust-crabtime-1.1.4
                          rust-crabtime-internal-1.1.4
                          rust-crc32fast-1.5.0
                          rust-criterion-0.8.2
                          rust-criterion-plot-0.8.2
                          rust-crossbeam-channel-0.5.15
                          rust-crossbeam-deque-0.8.6
                          rust-crossbeam-epoch-0.9.18
                          rust-crossbeam-utils-0.8.21
                          rust-crunchy-0.2.4
                          rust-crypto-common-0.1.7
                          rust-crypto-common-0.2.2
                          rust-ctr-0.9.2
                          rust-ctutils-0.4.2
                          rust-custom-derive-0.1.7
                          rust-daemonizable-0.2.0
                          rust-daemonizable-macros-0.2.0
                          rust-darling-0.23.0
                          rust-darling-core-0.23.0
                          rust-darling-macro-0.23.0
                          rust-deranged-0.5.8
                          rust-derivative-2.2.0
                          rust-derive-more-2.1.1
                          rust-derive-more-impl-2.1.1
                          rust-dialoguer-0.12.0
                          rust-diff-0.1.13
                          rust-difflib-0.4.0
                          rust-digest-0.11.3
                          rust-dirs-6.0.0
                          rust-dirs-sys-0.5.0
                          rust-dispatch2-0.3.1
                          rust-displaydoc-0.2.6
                          rust-divrem-1.0.0
                          rust-doc-comment-0.3.4
                          rust-downcast-0.11.0
                          rust-dtor-1.0.5
                          rust-dunce-1.0.5
                          rust-dyn-clone-1.0.20
                          rust-ed25519-1.5.3
                          rust-either-1.16.0
                          rust-embed-doc-image-0.1.4
                          rust-embedded-io-0.4.0
                          rust-embedded-io-0.6.1
                          rust-encode-unicode-1.0.0
                          rust-encoding-rs-0.8.35
                          rust-env-filter-1.0.1
                          rust-env-logger-0.11.10
                          rust-envtestkit-1.1.2
                          rust-equivalent-1.0.2
                          rust-errno-0.3.14
                          rust-fastrand-2.4.1
                          rust-fern-0.7.1
                          rust-find-msvc-tools-0.1.9
                          rust-flate2-1.1.9
                          rust-float-cmp-0.10.0
                          rust-fnv-1.0.7
                          rust-foldhash-0.1.5
                          rust-foreign-types-0.3.2
                          rust-foreign-types-shared-0.1.1
                          rust-form-urlencoded-1.2.2
                          rust-fragile-2.1.0
                          rust-fs-extra-1.3.0
                          rust-funty-2.0.0
                          rust-fuse-mt-0.6.4
                          rust-fuser-0.16.0
                          rust-fuser-0.17.0
                          rust-futures-0.3.32
                          rust-futures-channel-0.3.32
                          rust-futures-core-0.3.32
                          rust-futures-executor-0.3.32
                          rust-futures-io-0.3.32
                          rust-futures-macro-0.3.32
                          rust-futures-sink-0.3.32
                          rust-futures-task-0.3.32
                          rust-futures-timer-3.0.4
                          rust-futures-util-0.3.32
                          rust-generic-array-0.14.7
                          rust-generic-array-1.4.3
                          rust-generic-tests-0.1.3
                          rust-getrandom-0.2.17
                          rust-getrandom-0.3.4
                          rust-getrandom-0.4.2
                          rust-ghash-0.5.1
                          rust-gimli-0.32.3
                          rust-git2-0.20.4
                          rust-git2version-0.5.0
                          rust-glob-0.3.3
                          rust-h2-0.4.14
                          rust-half-2.7.1
                          rust-hashbrown-0.12.3
                          rust-hashbrown-0.15.5
                          rust-hashbrown-0.17.1
                          rust-hdrhistogram-7.5.4
                          rust-heck-0.5.0
                          rust-hermit-abi-0.5.2
                          rust-hex-0.4.3
                          rust-hmac-0.13.0
                          rust-hostname-0.4.2
                          rust-http-1.4.1
                          rust-http-body-1.0.1
                          rust-http-body-util-0.1.3
                          rust-httparse-1.10.1
                          rust-httpdate-1.0.3
                          rust-human-panic-2.0.8
                          rust-humantime-2.3.0
                          rust-hybrid-array-0.4.12
                          rust-hyper-1.10.1
                          rust-hyper-rustls-0.27.9
                          rust-hyper-timeout-0.5.2
                          rust-hyper-util-0.1.20
                          rust-iana-time-zone-0.1.65
                          rust-iana-time-zone-haiku-0.1.2
                          rust-icu-collections-2.2.0
                          rust-icu-locale-core-2.2.0
                          rust-icu-normalizer-2.2.0
                          rust-icu-normalizer-data-2.2.0
                          rust-icu-properties-2.2.0
                          rust-icu-properties-data-2.2.0
                          rust-icu-provider-2.2.0
                          rust-id-arena-2.3.0
                          rust-ident-case-1.0.1
                          rust-idna-1.1.0
                          rust-idna-adapter-1.2.2
                          rust-indexmap-1.9.3
                          rust-indexmap-2.14.0
                          rust-indicatif-0.18.4
                          rust-indoc-2.0.7
                          rust-inout-0.1.4
                          rust-inout-0.2.2
                          rust-instant-0.1.13
                          rust-ipnet-2.12.0
                          rust-is-executable-1.0.5
                          rust-is-terminal-polyfill-1.70.2
                          rust-iter-chunks-0.3.0
                          rust-itertools-0.13.0
                          rust-itertools-0.14.0
                          rust-itoa-1.0.18
                          rust-jiff-0.2.28
                          rust-jiff-static-0.2.28
                          rust-jni-0.22.4
                          rust-jni-macros-0.22.4
                          rust-jni-sys-0.4.1
                          rust-jni-sys-macros-0.4.1
                          rust-jobserver-0.1.34
                          rust-js-sys-0.3.99
                          rust-konst-0.4.3
                          rust-konst-proc-macros-0.4.1
                          rust-lazy-static-1.5.0
                          rust-leb128fmt-0.1.0
                          rust-libc-0.2.186
                          rust-libgit2-sys-0.18.5+1.9.4
                          rust-libredox-0.1.17
                          rust-libsodium-sys-0.2.7
                          rust-libssh2-sys-0.3.1
                          rust-libz-sys-1.1.29
                          rust-linktime-proc-macro-0.2.0
                          rust-linux-raw-sys-0.12.1
                          rust-litemap-0.8.2
                          rust-lock-api-0.4.14
                          rust-lockable-0.2.0
                          rust-log-0.4.30
                          rust-lru-0.14.0
                          rust-lru-slab-0.1.2
                          rust-lzzzz-2.0.0
                          rust-mach2-0.4.3
                          rust-matchers-0.2.0
                          rust-matchit-0.8.4
                          rust-maybe-owned-0.3.4
                          rust-memchr-2.8.1
                          rust-memoffset-0.9.1
                          rust-mime-0.3.17
                          rust-minimal-lexical-0.2.1
                          rust-miniz-oxide-0.8.9
                          rust-mio-1.2.1
                          rust-mockall-0.14.0
                          rust-mockall-derive-0.14.0
                          rust-nix-0.29.0
                          rust-nix-0.30.1
                          rust-nix-0.31.3
                          rust-nom-7.1.3
                          rust-normalize-line-endings-0.3.0
                          rust-ntapi-0.4.3
                          rust-num-conv-0.2.2
                          rust-num-traits-0.2.19
                          rust-num-cpus-1.17.0
                          rust-num-enum-0.7.6
                          rust-num-enum-derive-0.7.6
                          rust-num-threads-0.1.7
                          rust-objc2-0.6.4
                          rust-objc2-core-foundation-0.3.2
                          rust-objc2-encode-4.1.0
                          rust-objc2-foundation-0.3.2
                          rust-objc2-io-kit-0.3.2
                          rust-objc2-open-directory-0.3.2
                          rust-object-0.37.3
                          rust-once-cell-1.21.4
                          rust-once-cell-polyfill-1.70.2
                          rust-oorandom-11.1.5
                          rust-opaque-debug-0.3.1
                          rust-openssl-0.10.80
                          rust-openssl-macros-0.1.1
                          rust-openssl-probe-0.1.6
                          rust-openssl-probe-0.2.1
                          rust-openssl-src-300.6.0+3.6.2
                          rust-openssl-sys-0.9.116
                          rust-option-ext-0.2.0
                          rust-owo-colors-4.3.0
                          rust-page-size-0.6.0
                          rust-parking-lot-0.11.2
                          rust-parking-lot-0.12.5
                          rust-parking-lot-core-0.8.6
                          rust-parking-lot-core-0.9.12
                          rust-paste-1.0.15
                          rust-path-absolutize-3.1.1
                          rust-path-dedot-3.1.1
                          rust-pathdiff-0.2.3
                          rust-pbkdf2-0.13.0
                          rust-percent-encoding-2.3.2
                          rust-pin-project-1.1.13
                          rust-pin-project-internal-1.1.13
                          rust-pin-project-lite-0.2.17
                          rust-pkg-config-0.3.33
                          rust-plotters-0.3.7
                          rust-plotters-backend-0.3.7
                          rust-plotters-svg-0.3.7
                          rust-poly1305-0.8.0
                          rust-polyval-0.6.2
                          rust-portable-atomic-1.13.1
                          rust-portable-atomic-util-0.2.7
                          rust-postcard-1.1.3
                          rust-potential-utf-0.1.5
                          rust-powerfmt-0.2.0
                          rust-ppv-lite86-0.2.21
                          rust-predicates-3.1.4
                          rust-predicates-core-1.0.10
                          rust-predicates-tree-1.0.13
                          rust-pretty-assertions-1.4.1
                          rust-prettyplease-0.2.37
                          rust-proc-macro-crate-3.5.0
                          rust-proc-macro2-1.0.106
                          rust-prost-0.14.3
                          rust-prost-derive-0.14.3
                          rust-prost-types-0.14.3
                          rust-ptr-meta-0.1.4
                          rust-ptr-meta-derive-0.1.4
                          rust-quinn-0.11.9
                          rust-quinn-proto-0.11.14
                          rust-quinn-udp-0.5.14
                          rust-quote-1.0.45
                          rust-r-efi-5.3.0
                          rust-r-efi-6.0.0
                          rust-radium-0.7.0
                          rust-rand-0.8.6
                          rust-rand-0.9.4
                          rust-rand-0.10.1
                          rust-rand-chacha-0.3.1
                          rust-rand-chacha-0.9.0
                          rust-rand-core-0.6.4
                          rust-rand-core-0.9.5
                          rust-rand-core-0.10.1
                          rust-rayon-1.12.0
                          rust-rayon-core-1.13.0
                          rust-redox-syscall-0.2.16
                          rust-redox-syscall-0.5.18
                          rust-redox-users-0.5.2
                          rust-ref-cast-1.0.25
                          rust-ref-cast-impl-1.0.25
                          rust-regex-1.12.3
                          rust-regex-automata-0.4.14
                          rust-regex-syntax-0.8.10
                          rust-region-3.0.2
                          rust-relative-path-1.9.3
                          rust-rend-0.4.2
                          rust-reqwest-0.13.4
                          rust-ring-0.17.14
                          rust-rkyv-0.7.46
                          rust-rkyv-derive-0.7.46
                          rust-rpassword-7.5.4
                          rust-rstest-0.26.1
                          rust-rstest-macros-0.26.1
                          rust-rstest-reuse-0.7.0
                          rust-rtoolbox-0.0.5
                          rust-rust-decimal-1.42.0
                          rust-rustc-demangle-0.1.27
                          rust-rustc-hash-2.1.2
                          rust-rustc-version-0.4.1
                          rust-rustix-1.1.4
                          rust-rustls-0.23.40
                          rust-rustls-native-certs-0.8.4
                          rust-rustls-pki-types-1.14.1
                          rust-rustls-platform-verifier-0.7.0
                          rust-rustls-platform-verifier-android-0.1.1
                          rust-rustls-webpki-0.103.13
                          rust-rustversion-1.0.22
                          rust-salsa20-0.11.0
                          rust-same-file-1.0.6
                          rust-schannel-0.1.29
                          rust-schemars-0.9.0
                          rust-schemars-1.2.1
                          rust-scopeguard-1.2.0
                          rust-scrypt-0.12.0
                          rust-seahash-4.1.0
                          rust-security-framework-3.7.0
                          rust-security-framework-sys-2.17.0
                          rust-semver-1.0.28
                          rust-serde-1.0.228
                          rust-serde-core-1.0.228
                          rust-serde-derive-1.0.228
                          rust-serde-json-1.0.150
                          rust-serde-spanned-0.6.9
                          rust-serde-spanned-1.1.1
                          rust-serde-with-3.20.0
                          rust-serde-with-macros-3.20.0
                          rust-sha2-0.11.0
                          rust-sharded-slab-0.1.7
                          rust-shell-words-1.1.1
                          rust-shlex-2.0.1
                          rust-signal-hook-0.4.4
                          rust-signal-hook-registry-1.4.8
                          rust-signature-1.6.4
                          rust-simd-adler32-0.3.9
                          rust-simd-cesu8-1.1.1
                          rust-simdutf8-0.1.5
                          rust-slab-0.4.12
                          rust-smallvec-1.15.1
                          rust-socket2-0.6.4
                          rust-sodiumoxide-0.2.7
                          rust-stable-deref-trait-1.2.1
                          rust-static-assertions-1.1.0
                          rust-strsim-0.11.1
                          rust-subtle-2.6.1
                          rust-syn-1.0.109
                          rust-syn-2.0.117
                          rust-syn-3.0.3
                          rust-sync-wrapper-1.0.2
                          rust-synstructure-0.13.2
                          rust-sysinfo-0.38.4
                          rust-sysinfo-0.39.3
                          rust-syslog-7.0.0
                          rust-system-configuration-0.7.0
                          rust-system-configuration-sys-0.6.0
                          rust-tap-1.0.1
                          rust-tempfile-3.27.0
                          rust-termtree-0.5.1
                          rust-thiserror-1.0.69
                          rust-thiserror-2.0.18
                          rust-thiserror-impl-1.0.69
                          rust-thiserror-impl-2.0.18
                          rust-thread-local-1.1.9
                          rust-threadpool-1.8.1
                          rust-time-0.3.47
                          rust-time-core-0.1.8
                          rust-time-macros-0.2.27
                          rust-tinystr-0.8.3
                          rust-tinytemplate-1.2.1
                          rust-tinyvec-1.11.0
                          rust-tinyvec-macros-0.1.1
                          rust-tokio-1.52.3
                          rust-tokio-macros-2.7.0
                          rust-tokio-rustls-0.26.4
                          rust-tokio-stream-0.1.18
                          rust-tokio-util-0.7.18
                          rust-toml-0.8.23
                          rust-toml-1.1.2+spec-1.1.0
                          rust-toml-datetime-0.6.11
                          rust-toml-datetime-1.1.1+spec-1.1.0
                          rust-toml-edit-0.22.27
                          rust-toml-edit-0.25.12+spec-1.1.0
                          rust-toml-parser-1.1.2+spec-1.1.0
                          rust-toml-write-0.1.2
                          rust-toml-writer-1.1.1+spec-1.1.0
                          rust-tonic-0.14.6
                          rust-tonic-prost-0.14.6
                          rust-tower-0.5.3
                          rust-tower-http-0.6.11
                          rust-tower-layer-0.3.3
                          rust-tower-service-0.3.3
                          rust-tracing-0.1.44
                          rust-tracing-attributes-0.1.31
                          rust-tracing-core-0.1.36
                          rust-tracing-subscriber-0.3.23
                          rust-try-lock-0.2.5
                          rust-typenum-1.20.1
                          rust-typewit-1.15.2
                          rust-unicode-ident-1.0.24
                          rust-unicode-segmentation-1.13.3
                          rust-unicode-width-0.2.2
                          rust-unicode-xid-0.2.6
                          rust-unit-prefix-0.5.2
                          rust-universal-hash-0.5.1
                          rust-untrusted-0.9.0
                          rust-url-2.5.8
                          rust-users-0.11.0
                          rust-utf8-width-0.1.8
                          rust-utf8-iter-1.0.4
                          rust-utf8parse-0.2.2
                          rust-uuid-1.23.2
                          rust-valuable-0.1.1
                          rust-vcpkg-0.2.15
                          rust-version-check-0.9.5
                          rust-wait-timeout-0.2.1
                          rust-walkdir-2.5.0
                          rust-want-0.3.1
                          rust-wasi-0.11.1+wasi-snapshot-preview1
                          rust-wasip2-1.0.3+wasi-0.2.9
                          rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
                          rust-wasm-bindgen-0.2.122
                          rust-wasm-bindgen-futures-0.4.72
                          rust-wasm-bindgen-macro-0.2.122
                          rust-wasm-bindgen-macro-support-0.2.122
                          rust-wasm-bindgen-shared-0.2.122
                          rust-wasm-encoder-0.244.0
                          rust-wasm-metadata-0.244.0
                          rust-wasmparser-0.244.0
                          rust-web-sys-0.3.99
                          rust-web-time-1.1.0
                          rust-webpki-root-certs-1.0.7
                          rust-winapi-0.3.9
                          rust-winapi-i686-pc-windows-gnu-0.4.0
                          rust-winapi-util-0.1.11
                          rust-winapi-x86-64-pc-windows-gnu-0.4.0
                          rust-windows-0.62.2
                          rust-windows-collections-0.3.2
                          rust-windows-core-0.62.2
                          rust-windows-future-0.3.2
                          rust-windows-implement-0.60.2
                          rust-windows-interface-0.59.3
                          rust-windows-link-0.2.1
                          rust-windows-numerics-0.3.1
                          rust-windows-registry-0.6.1
                          rust-windows-result-0.4.1
                          rust-windows-strings-0.5.1
                          rust-windows-sys-0.52.0
                          rust-windows-sys-0.59.0
                          rust-windows-sys-0.60.2
                          rust-windows-sys-0.61.2
                          rust-windows-targets-0.52.6
                          rust-windows-targets-0.53.5
                          rust-windows-threading-0.2.1
                          rust-windows-aarch64-gnullvm-0.52.6
                          rust-windows-aarch64-gnullvm-0.53.1
                          rust-windows-aarch64-msvc-0.52.6
                          rust-windows-aarch64-msvc-0.53.1
                          rust-windows-i686-gnu-0.52.6
                          rust-windows-i686-gnu-0.53.1
                          rust-windows-i686-gnullvm-0.52.6
                          rust-windows-i686-gnullvm-0.53.1
                          rust-windows-i686-msvc-0.52.6
                          rust-windows-i686-msvc-0.53.1
                          rust-windows-x86-64-gnu-0.52.6
                          rust-windows-x86-64-gnu-0.53.1
                          rust-windows-x86-64-gnullvm-0.52.6
                          rust-windows-x86-64-gnullvm-0.53.1
                          rust-windows-x86-64-msvc-0.52.6
                          rust-windows-x86-64-msvc-0.53.1
                          rust-winnow-0.7.15
                          rust-winnow-1.0.3
                          rust-wit-bindgen-0.51.0
                          rust-wit-bindgen-0.57.1
                          rust-wit-bindgen-core-0.51.0
                          rust-wit-bindgen-rust-0.51.0
                          rust-wit-bindgen-rust-macro-0.51.0
                          rust-wit-component-0.244.0
                          rust-wit-parser-0.244.0
                          rust-writeable-0.6.3
                          rust-wyz-0.5.1
                          rust-yansi-1.0.1
                          rust-yoke-0.8.2
                          rust-yoke-derive-0.8.2
                          rust-zerocopy-0.8.50
                          rust-zerocopy-derive-0.8.50
                          rust-zerofrom-0.1.8
                          rust-zerofrom-derive-0.1.7
                          rust-zeroize-1.8.2
                          rust-zerotrie-0.2.4
                          rust-zerovec-0.11.6
                          rust-zerovec-derive-0.11.3
                          rust-zmij-1.0.21))
 (rust-hdmaster =>
                (list rust-addr2line-0.27.1
                      rust-adler2-2.0.1
                      rust-aead-0.5.2
                      rust-aes-0.8.4
                      rust-aes-gcm-0.10.3
                      rust-allocator-api2-0.2.22
                      rust-android-system-properties-0.1.7
                      rust-anstream-1.0.0
                      rust-anstyle-1.0.14
                      rust-anstyle-parse-1.0.0
                      rust-anstyle-query-1.1.5
                      rust-anstyle-wincon-3.0.11
                      rust-anyhow-1.0.104
                      rust-array-init-2.1.0
                      rust-arrayvec-0.7.8
                      rust-atomic-time-0.2.1
                      rust-autocfg-1.5.1
                      rust-backtrace-0.3.77
                      rust-base16ct-0.2.0
                      rust-base64-0.13.1
                      rust-base64-0.22.1
                      rust-base64-0.23.1
                      rust-base64ct-1.8.3
                      rust-binary-layout-4.0.2
                      rust-binrw-0.15.2
                      rust-binrw-derive-0.15.2
                      rust-bip39-2.2.2
                      rust-bitcoin-consensus-encoding-1.1.0
                      rust-bitcoin-internals-0.6.0
                      rust-bitcoin-io-0.1.101
                      rust-bitcoin-hashes-0.14.101
                      rust-bitflags-1.3.2
                      rust-bitflags-2.13.1
                      rust-block-buffer-0.10.4
                      rust-block-buffer-0.12.2
                      rust-borsh-1.9.0
                      rust-borsh-derive-1.9.0
                      rust-bs58-0.5.1
                      rust-bumpalo-3.20.4
                      rust-byte-unit-5.2.6
                      rust-bytemuck-1.25.2
                      rust-bytes-1.11.1
                      rust-cc-1.4.2
                      rust-cfg-if-1.0.4
                      rust-cfg-aliases-0.2.2
                      rust-chacha20-0.9.1
                      rust-chacha20-0.10.2
                      rust-chacha20poly1305-0.10.1
                      rust-chrono-0.4.45
                      rust-cipher-0.4.4
                      rust-cipher-0.5.2
                      rust-clap-4.6.6
                      rust-clap-logflag-0.3.0
                      rust-clap-builder-4.6.6
                      rust-clap-derive-4.6.4
                      rust-clap-lex-1.1.0
                      rust-cmov-0.5.4
                      rust-colorchoice-1.0.5
                      rust-colored-2.2.0
                      rust-console-0.16.8
                      rust-const-oid-0.9.6
                      rust-const-oid-0.10.3
                      rust-const-panic-0.2.17
                      rust-conv-0.3.3
                      rust-convert-case-0.10.0
                      rust-core-foundation-sys-0.8.7
                      rust-cpufeatures-0.2.17
                      rust-cpufeatures-0.3.2
                      rust-crossbeam-deque-0.8.8
                      rust-crossbeam-epoch-0.9.21
                      rust-crossbeam-utils-0.8.23
                      rust-cryfs-blobstore-2.0.0-alpha3.e2da97b
                      rust-cryfs-blockstore-2.0.0-alpha3.e2da97b
                      rust-cryfs-cli-utils-2.0.0-alpha3.e2da97b
                      rust-cryfs-concurrent-store-2.0.0-alpha3.e2da97b
                      rust-cryfs-config-2.0.0-alpha3.e2da97b
                      rust-cryfs-crypto-2.0.0-alpha3.e2da97b
                      rust-cryfs-filesystem-2.0.0-alpha3.e2da97b
                      rust-cryfs-fsblobstore-2.0.0-alpha3.e2da97b
                      rust-cryfs-rustfs-2.0.0-alpha3.e2da97b
                      rust-cryfs-utils-2.0.0-alpha3.e2da97b
                      rust-cryfs-version-2.0.0-alpha3.e2da97b
                      rust-crypto-bigint-0.5.5
                      rust-crypto-common-0.1.6
                      rust-crypto-common-0.2.2
                      rust-ctr-0.9.2
                      rust-ctutils-0.4.9
                      rust-curve25519-dalek-4.1.3
                      rust-curve25519-dalek-derive-0.1.1
                      rust-custom-derive-0.1.7
                      rust-darling-0.24.1
                      rust-darling-core-0.24.1
                      rust-darling-macro-0.24.1
                      rust-der-0.7.10
                      rust-deranged-0.5.9
                      rust-derive-more-2.1.1
                      rust-derive-more-impl-2.1.1
                      rust-digest-0.10.7
                      rust-digest-0.11.3
                      rust-dirs-6.0.0
                      rust-dirs-sys-0.5.0
                      rust-dispatch2-0.3.1
                      rust-displaydoc-0.2.7
                      rust-divrem-1.0.0
                      rust-doc-comment-0.3.4
                      rust-dyn-clone-1.0.20
                      rust-ecdsa-0.16.9
                      rust-ed25519-1.5.3
                      rust-ed25519-2.2.3
                      rust-ed25519-dalek-2.2.0
                      rust-either-1.19.0
                      rust-elliptic-curve-0.13.8
                      rust-embed-doc-image-0.1.4
                      rust-encode-unicode-1.0.0
                      rust-equivalent-1.0.3
                      rust-errno-0.3.14
                      rust-fastrand-2.5.0
                      rust-fern-0.7.1
                      rust-ff-0.13.1
                      rust-fiat-crypto-0.2.9
                      rust-find-msvc-tools-0.1.10
                      rust-foldhash-0.1.5
                      rust-foreign-types-0.3.2
                      rust-foreign-types-shared-0.1.1
                      rust-form-urlencoded-1.2.3
                      rust-fuser-0.17.0
                      rust-futures-0.3.34
                      rust-futures-channel-0.3.34
                      rust-futures-core-0.3.34
                      rust-futures-executor-0.3.34
                      rust-futures-io-0.3.34
                      rust-futures-macro-0.3.34
                      rust-futures-sink-0.3.34
                      rust-futures-task-0.3.34
                      rust-futures-util-0.3.34
                      rust-generic-array-0.14.9
                      rust-generic-array-1.4.5
                      rust-getrandom-0.2.17
                      rust-getrandom-0.3.4
                      rust-getrandom-0.4.3
                      rust-ghash-0.5.1
                      rust-gimli-0.34.0
                      rust-git2-0.20.4
                      rust-git2version-0.5.0
                      rust-group-0.13.0
                      rust-hashbrown-0.12.3
                      rust-hashbrown-0.15.5
                      rust-hashbrown-0.17.2
                      rust-heck-0.5.0
                      rust-hex-0.4.3
                      rust-hex-conservative-0.2.2
                      rust-hex-conservative-1.2.0
                      rust-hmac-0.12.1
                      rust-hmac-0.13.0
                      rust-hostname-0.4.2
                      rust-human-panic-2.0.8
                      rust-humantime-2.4.0
                      rust-hybrid-array-0.4.16
                      rust-iana-time-zone-0.1.65
                      rust-iana-time-zone-haiku-0.1.2
                      rust-icu-collections-2.4.0
                      rust-icu-locale-core-2.4.0
                      rust-icu-normalizer-2.4.0
                      rust-icu-normalizer-data-2.4.0
                      rust-icu-properties-2.4.0
                      rust-icu-properties-data-2.4.0
                      rust-icu-provider-2.4.0
                      rust-ident-case-1.0.1
                      rust-idna-1.1.0
                      rust-idna-adapter-1.2.2
                      rust-indexmap-1.9.3
                      rust-indexmap-2.14.2
                      rust-indicatif-0.18.6
                      rust-inout-0.1.4
                      rust-inout-0.2.6
                      rust-is-terminal-polyfill-1.70.2
                      rust-itertools-0.14.0
                      rust-itoa-1.0.18
                      rust-jiff-0.2.46
                      rust-jiff-1.1.1
                      rust-jiff-core-0.1.8
                      rust-jiff-core-1.1.1
                      rust-jiff-static-0.2.46
                      rust-jiff-static-1.1.1
                      rust-jiff-tzdb-0.1.10
                      rust-jiff-tzdb-1.0.0
                      rust-jiff-tzdb-platform-0.1.3
                      rust-jiff-tzdb-platform-1.0.0
                      rust-jobserver-0.1.35
                      rust-js-sys-0.3.107
                      rust-konst-0.4.3
                      rust-konst-proc-macros-0.4.1
                      rust-lazy-static-1.5.0
                      rust-libc-0.2.189
                      rust-libgit2-sys-0.18.8+1.9.7
                      rust-libredox-0.1.25
                      rust-libsodium-sys-0.2.7
                      rust-libssh2-sys-0.3.4
                      rust-libz-sys-1.1.33
                      rust-linux-raw-sys-0.12.1
                      rust-litemap-0.8.3
                      rust-lock-api-0.4.14
                      rust-lockable-0.2.0
                      rust-log-0.4.33
                      rust-lru-0.14.0
                      rust-lzzzz-2.0.0
                      rust-mach2-0.4.3
                      rust-maybe-owned-0.3.4
                      rust-memchr-2.8.3
                      rust-memoffset-0.9.1
                      rust-miniz-oxide-0.9.1
                      rust-nix-0.30.1
                      rust-nix-0.31.4
                      rust-ntapi-0.4.3
                      rust-num-conv-0.2.2
                      rust-num-traits-0.2.19
                      rust-num-enum-0.7.6
                      rust-num-enum-derive-0.7.6
                      rust-num-threads-0.1.8
                      rust-objc2-0.6.5
                      rust-objc2-core-foundation-0.3.2
                      rust-objc2-encode-4.1.0
                      rust-objc2-foundation-0.3.2
                      rust-objc2-io-kit-0.3.2
                      rust-objc2-open-directory-0.3.2
                      rust-object-0.40.0
                      rust-once-cell-1.21.4
                      rust-once-cell-polyfill-1.70.2
                      rust-opaque-debug-0.3.1
                      rust-openssl-0.10.82
                      rust-openssl-macros-0.1.1
                      rust-openssl-probe-0.1.6
                      rust-openssl-src-300.6.1+3.6.3
                      rust-openssl-sys-0.9.118
                      rust-option-ext-0.2.0
                      rust-owo-colors-4.4.2
                      rust-p256-0.13.2
                      rust-page-size-0.6.0
                      rust-parking-lot-0.12.5
                      rust-parking-lot-core-0.9.12
                      rust-paste-1.0.15
                      rust-path-absolutize-3.1.1
                      rust-path-dedot-3.1.1
                      rust-pbkdf2-0.13.0
                      rust-pem-rfc7468-0.7.0
                      rust-percent-encoding-2.3.2
                      rust-pin-project-lite-0.2.17
                      rust-pkcs8-0.10.2
                      rust-pkg-config-0.3.34
                      rust-poly1305-0.8.0
                      rust-polyval-0.6.2
                      rust-portable-atomic-1.15.0
                      rust-portable-atomic-util-0.2.8
                      rust-potential-utf-0.1.6
                      rust-powerfmt-0.2.1
                      rust-ppv-lite86-0.2.21
                      rust-primeorder-0.13.6
                      rust-proc-macro-crate-3.5.0
                      rust-proc-macro2-1.0.107
                      rust-quote-1.0.47
                      rust-r-efi-5.3.0
                      rust-r-efi-6.0.0
                      rust-rand-0.8.7
                      rust-rand-0.9.5
                      rust-rand-0.10.5
                      rust-rand-chacha-0.3.1
                      rust-rand-chacha-0.9.0
                      rust-rand-core-0.6.4
                      rust-rand-core-0.9.5
                      rust-rand-core-0.10.1
                      rust-rayon-1.12.0
                      rust-rayon-core-1.13.0
                      rust-redox-syscall-0.5.18
                      rust-redox-users-0.5.3
                      rust-ref-cast-1.0.27
                      rust-ref-cast-impl-1.0.27
                      rust-region-3.0.2
                      rust-rfc6979-0.4.0
                      rust-rpassword-7.5.5
                      rust-rtoolbox-0.0.6
                      rust-rust-decimal-1.43.0
                      rust-rustc-demangle-0.1.28
                      rust-rustc-version-0.4.1
                      rust-rustix-1.1.4
                      rust-rustversion-1.0.23
                      rust-salsa20-0.11.0
                      rust-same-file-1.0.6
                      rust-schemars-0.9.0
                      rust-schemars-1.2.3
                      rust-scopeguard-1.2.0
                      rust-scrypt-0.12.0
                      rust-sec1-0.7.3
                      rust-secp256k1-0.31.1
                      rust-secp256k1-sys-0.11.0
                      rust-semver-1.0.28
                      rust-serde-1.0.229
                      rust-serde-core-1.0.229
                      rust-serde-derive-1.0.229
                      rust-serde-json-1.0.151
                      rust-serde-spanned-1.1.3
                      rust-serde-with-3.25.0
                      rust-serde-with-macros-3.25.0
                      rust-sha2-0.10.9
                      rust-sha2-0.11.3
                      rust-shlex-2.0.1
                      rust-signal-hook-0.4.6
                      rust-signal-hook-registry-1.4.9
                      rust-signature-1.6.4
                      rust-signature-2.2.0
                      rust-slab-0.4.12
                      rust-smallvec-1.15.2
                      rust-sodiumoxide-0.2.7
                      rust-spki-0.7.3
                      rust-stable-deref-trait-1.2.1
                      rust-static-assertions-1.1.0
                      rust-strsim-0.11.1
                      rust-subtle-2.6.1
                      rust-syn-1.0.109
                      rust-syn-2.0.119
                      rust-syn-3.0.3
                      rust-synstructure-0.14.0
                      rust-sysinfo-0.38.4
                      rust-sysinfo-0.39.6
                      rust-syslog-7.0.0
                      rust-tempfile-3.27.0
                      rust-thiserror-1.0.69
                      rust-thiserror-2.0.20
                      rust-thiserror-impl-1.0.69
                      rust-thiserror-impl-2.0.20
                      rust-time-0.3.55
                      rust-time-core-0.1.9
                      rust-time-macros-0.2.32
                      rust-tinystr-0.8.5
                      rust-tinyvec-1.12.0
                      rust-tinyvec-macros-0.1.1
                      rust-tokio-1.53.1
                      rust-tokio-macros-2.7.2
                      rust-tokio-stream-0.1.19
                      rust-tokio-util-0.7.20
                      rust-toml-1.2.3+spec-1.1.0
                      rust-toml-datetime-1.1.3+spec-1.1.0
                      rust-toml-edit-0.25.21+spec-1.1.0
                      rust-toml-parser-1.1.7+spec-1.1.0
                      rust-toml-writer-1.2.0+spec-1.1.0
                      rust-typenum-1.20.1
                      rust-typewit-1.15.2
                      rust-unicode-ident-1.0.24
                      rust-unicode-normalization-0.1.25
                      rust-unicode-segmentation-1.14.0
                      rust-unicode-width-0.2.3
                      rust-unicode-xid-0.2.6
                      rust-unit-prefix-0.5.2
                      rust-universal-hash-0.5.1
                      rust-url-2.5.9
                      rust-utf8-width-0.1.9
                      rust-utf8-iter-1.1.0
                      rust-utf8parse-0.2.2
                      rust-utf-types-1.0.0
                      rust-uuid-1.29.3
                      rust-vcpkg-0.2.15
                      rust-version-check-0.9.5
                      rust-walkdir-2.5.1
                      rust-wasi-0.11.1+wasi-snapshot-preview1
                      rust-wasip2-1.0.4+wasi-0.2.12
                      rust-wasm-bindgen-0.2.130
                      rust-wasm-bindgen-macro-0.2.130
                      rust-wasm-bindgen-macro-support-0.2.130
                      rust-wasm-bindgen-shared-0.2.130
                      rust-web-time-1.1.0
                      rust-winapi-0.3.9
                      rust-winapi-i686-pc-windows-gnu-0.4.0
                      rust-winapi-util-0.1.11
                      rust-winapi-x86-64-pc-windows-gnu-0.4.0
                      rust-windows-0.62.2
                      rust-windows-collections-0.3.2
                      rust-windows-core-0.62.2
                      rust-windows-future-0.3.2
                      rust-windows-implement-0.60.2
                      rust-windows-interface-0.59.3
                      rust-windows-link-0.2.1
                      rust-windows-link-0.101.0
                      rust-windows-numerics-0.3.1
                      rust-windows-result-0.4.1
                      rust-windows-strings-0.5.1
                      rust-windows-sys-0.48.0
                      rust-windows-sys-0.52.0
                      rust-windows-sys-0.61.2
                      rust-windows-targets-0.48.5
                      rust-windows-targets-0.52.6
                      rust-windows-threading-0.2.1
                      rust-windows-aarch64-gnullvm-0.48.5
                      rust-windows-aarch64-gnullvm-0.52.6
                      rust-windows-aarch64-msvc-0.48.5
                      rust-windows-aarch64-msvc-0.52.6
                      rust-windows-i686-gnu-0.48.5
                      rust-windows-i686-gnu-0.52.6
                      rust-windows-i686-gnullvm-0.52.6
                      rust-windows-i686-msvc-0.48.5
                      rust-windows-i686-msvc-0.52.6
                      rust-windows-x86-64-gnu-0.48.5
                      rust-windows-x86-64-gnu-0.52.6
                      rust-windows-x86-64-gnullvm-0.48.5
                      rust-windows-x86-64-gnullvm-0.52.6
                      rust-windows-x86-64-msvc-0.48.5
                      rust-windows-x86-64-msvc-0.52.6
                      rust-winnow-1.0.5
                      rust-wit-bindgen-0.57.1
                      rust-writeable-0.6.4
                      rust-yoke-0.8.4
                      rust-yoke-derive-0.8.4
                      rust-zerocopy-0.8.56
                      rust-zerocopy-derive-0.8.56
                      rust-zerofrom-0.1.8
                      rust-zerofrom-derive-0.1.8
                      rust-zeroize-1.9.0
                      rust-zeroize-derive-1.5.0
                      rust-zerotrie-0.2.5
                      rust-zerovec-0.11.9
                      rust-zerovec-derive-0.11.7
                      rust-zmij-1.0.23))
 (rust-imacacheproxy =>
                     (list rust-abnf-core-0.6.1
                           rust-accesskit-0.25.2
                           rust-adler2-2.0.1
                           rust-aes-0.9.4
                           rust-ahash-0.8.17
                           rust-aho-corasick-1.1.5
                           rust-aliasable-0.1.3
                           rust-allocator-api2-0.2.22
                           rust-android-activity-0.6.2
                           rust-android-system-properties-0.1.7
                           rust-anstream-1.0.1
                           rust-anstyle-1.0.15
                           rust-anstyle-parse-1.0.1
                           rust-anstyle-query-1.1.6
                           rust-anstyle-wincon-3.0.12
                           rust-anyhow-1.0.105
                           rust-arboard-3.7.0
                           rust-arrayvec-0.7.9
                           rust-arrow-60.2.0
                           rust-arrow-arith-60.2.0
                           rust-arrow-array-60.2.0
                           rust-arrow-buffer-60.2.0
                           rust-arrow-cast-60.2.0
                           rust-arrow-cmp-60.2.0
                           rust-arrow-data-60.2.0
                           rust-arrow-ord-60.2.0
                           rust-arrow-row-60.2.0
                           rust-arrow-schema-60.2.0
                           rust-arrow-select-60.2.0
                           rust-arrow-string-60.2.0
                           rust-as-raw-xcb-connection-1.0.1
                           rust-asn1-rs-0.7.2
                           rust-asn1-rs-derive-0.6.0
                           rust-asn1-rs-impl-0.2.0
                           rust-async-channel-1.9.0
                           rust-async-channel-2.5.0
                           rust-async-compression-0.4.54
                           rust-async-imap-0.12.0
                           rust-async-stream-0.3.6
                           rust-async-stream-impl-0.3.6
                           rust-async-trait-0.1.92
                           rust-atoi-2.0.0
                           rust-atoi-3.1.1
                           rust-atomic-waker-1.1.2
                           rust-autocfg-1.5.2
                           rust-axum-0.8.9
                           rust-axum-core-0.5.6
                           rust-base64-0.22.1
                           rust-base64-0.23.1
                           rust-bigdecimal-0.4.11
                           rust-bit-set-0.10.0
                           rust-bit-vec-0.9.1
                           rust-bitflags-1.3.2
                           rust-bitflags-2.13.2
                           rust-block-buffer-0.12.2
                           rust-block-padding-0.4.2
                           rust-block2-0.5.1
                           rust-block2-0.6.2
                           rust-borsh-1.9.0
                           rust-borsh-derive-1.9.0
                           rust-bounded-static-0.8.0
                           rust-bounded-static-derive-0.8.0
                           rust-bumpalo-3.20.4
                           rust-bytemuck-1.25.2
                           rust-bytemuck-derive-1.12.1
                           rust-byteorder-1.5.1
                           rust-byteorder-lite-0.1.0
                           rust-bytes-1.12.2
                           rust-calloop-0.13.0
                           rust-calloop-wayland-source-0.3.0
                           rust-cbc-0.2.1
                           rust-cc-1.14.0
                           rust-cfg-if-1.0.5
                           rust-cfg-aliases-0.2.2
                           rust-cgl-0.3.2
                           rust-chacha20-0.10.2
                           rust-charset-0.1.5
                           rust-chrono-0.4.46
                           rust-cipher-0.5.3
                           rust-clap-4.6.10
                           rust-clap-builder-4.6.10
                           rust-clap-derive-4.6.9
                           rust-clap-lex-1.1.2
                           rust-clipboard-win-5.5.0
                           rust-cmov-0.5.4
                           rust-codespan-reporting-0.13.1
                           rust-color-0.3.3
                           rust-colorchoice-1.0.6
                           rust-compression-codecs-0.4.49
                           rust-compression-core-0.4.34
                           rust-concurrent-queue-2.5.0
                           rust-const-oid-0.10.3
                           rust-const-random-0.1.20
                           rust-const-random-macro-0.1.18
                           rust-core-foundation-0.9.4
                           rust-core-foundation-0.10.1
                           rust-core-foundation-sys-0.8.7
                           rust-core-graphics-0.23.2
                           rust-core-graphics-types-0.1.3
                           rust-core-detect-1.0.0
                           rust-cpubits-0.1.1
                           rust-cpufeatures-0.3.2
                           rust-crc-3.4.0
                           rust-crc-catalog-2.5.0
                           rust-crc32fast-1.5.6
                           rust-crossbeam-queue-0.3.14
                           rust-crossbeam-utils-0.8.23
                           rust-crunchy-0.2.4
                           rust-crypto-common-0.2.2
                           rust-ctutils-0.4.9
                           rust-cursor-icon-1.2.0
                           rust-darling-0.20.11
                           rust-darling-core-0.20.11
                           rust-darling-macro-0.20.11
                           rust-data-encoding-2.11.1
                           rust-der-parser-10.0.0
                           rust-deranged-0.5.9
                           rust-derive-where-1.7.0
                           rust-derive-more-2.1.1
                           rust-derive-more-impl-2.1.1
                           rust-digest-0.11.3
                           rust-dispatch-0.2.0
                           rust-dispatch2-0.3.1
                           rust-displaydoc-0.2.7
                           rust-dlib-0.5.3
                           rust-document-features-0.2.12
                           rust-dotenvy-0.15.7
                           rust-downcast-rs-1.2.1
                           rust-dpi-0.1.2
                           rust-ecolor-0.38.1
                           rust-eframe-0.38.1
                           rust-egui-0.38.1
                           rust-egui-wgpu-0.38.1
                           rust-egui-winit-0.38.1
                           rust-egui-glow-0.38.1
                           rust-either-1.19.0
                           rust-emath-0.38.1
                           rust-encoding-rs-0.8.44
                           rust-endi-1.1.1
                           rust-env-logger-0.10.2
                           rust-epaint-0.38.1
                           rust-epaint-default-fonts-0.38.1
                           rust-equivalent-1.0.3
                           rust-errno-0.3.15
                           rust-error-code-3.4.0
                           rust-etcetera-0.11.0
                           rust-euclid-0.22.14
                           rust-event-listener-2.5.3
                           rust-event-listener-5.4.2
                           rust-event-listener-strategy-0.5.4
                           rust-fastrand-2.5.0
                           rust-fax-0.2.7
                           rust-fdeflate-0.3.7
                           rust-fearless-simd-1.3.0
                           rust-fearless-simd-macros-0.1.0
                           rust-find-msvc-tools-0.1.18
                           rust-fixedbitset-0.5.9
                           rust-flate2-1.1.11
                           rust-flume-0.12.0
                           rust-fnv-1.0.7
                           rust-foldhash-0.1.5
                           rust-foldhash-0.2.0
                           rust-font-types-0.12.7
                           rust-foreign-types-0.5.0
                           rust-foreign-types-macros-0.2.4
                           rust-foreign-types-shared-0.3.1
                           rust-form-urlencoded-1.2.3
                           rust-futures-channel-0.3.34
                           rust-futures-core-0.3.34
                           rust-futures-executor-0.3.34
                           rust-futures-intrusive-0.5.0
                           rust-futures-io-0.3.34
                           rust-futures-lite-2.7.0
                           rust-futures-macro-0.3.34
                           rust-futures-sink-0.3.34
                           rust-futures-task-0.3.34
                           rust-futures-util-0.3.34
                           rust-generic-array-0.14.7
                           rust-gethostname-1.1.0
                           rust-getrandom-0.2.17
                           rust-getrandom-0.3.4
                           rust-getrandom-0.4.4
                           rust-gl-generator-0.14.0
                           rust-glifo-0.5.0
                           rust-glob-0.3.4
                           rust-glow-0.17.0
                           rust-glutin-0.32.3
                           rust-glutin-winit-0.5.0
                           rust-glutin-egl-sys-0.7.1
                           rust-glutin-glx-sys-0.6.1
                           rust-glutin-wgl-sys-0.6.1
                           rust-guillotiere-0.7.0
                           rust-half-2.7.1
                           rust-harfrust-0.15.0
                           rust-hashbrown-0.15.5
                           rust-hashbrown-0.16.1
                           rust-hashbrown-0.17.2
                           rust-hashlink-0.11.1
                           rust-heck-0.4.1
                           rust-heck-0.5.0
                           rust-hermit-abi-0.5.3
                           rust-hex-0.4.3
                           rust-hkdf-0.13.0
                           rust-hmac-0.13.0
                           rust-http-1.6.0
                           rust-http-body-1.1.0
                           rust-http-body-util-0.1.5
                           rust-httparse-1.10.1
                           rust-httpdate-1.0.4
                           rust-humantime-2.4.0
                           rust-hybrid-array-0.4.16
                           rust-hyper-1.13.1
                           rust-hyper-rustls-0.27.11
                           rust-hyper-util-0.1.22
                           rust-iana-time-zone-0.1.65
                           rust-iana-time-zone-haiku-0.1.2
                           rust-icu-collections-2.4.0
                           rust-icu-locale-core-2.4.0
                           rust-icu-normalizer-2.4.0
                           rust-icu-normalizer-data-2.4.0
                           rust-icu-properties-2.4.0
                           rust-icu-properties-data-2.4.0
                           rust-icu-provider-2.4.0
                           rust-ident-case-1.0.1
                           rust-idna-1.1.0
                           rust-idna-adapter-1.2.2
                           rust-image-0.25.10
                           rust-imap-codec-2.0.0-alpha.10
                           rust-imap-proto-0.17.0
                           rust-imap-types-2.0.0-alpha.8
                           rust-indexmap-2.15.0
                           rust-indoc-2.0.8
                           rust-inout-0.2.6
                           rust-ipnet-2.12.3
                           rust-is-terminal-0.4.17
                           rust-is-terminal-polyfill-1.70.2
                           rust-itertools-0.14.0
                           rust-itertools-0.15.0
                           rust-itoa-1.0.19
                           rust-jni-0.22.5
                           rust-jni-macros-0.22.5
                           rust-jni-sys-0.3.1
                           rust-jni-sys-0.4.1
                           rust-jni-sys-macros-0.4.1
                           rust-jobserver-0.1.36
                           rust-js-sys-0.3.107
                           rust-khronos-api-3.1.0
                           rust-kurbo-0.13.2
                           rust-lazy-static-1.5.1
                           rust-lexical-core-1.0.6
                           rust-lexical-parse-float-1.0.6
                           rust-lexical-parse-integer-1.0.6
                           rust-lexical-util-1.0.7
                           rust-lexical-write-float-1.0.6
                           rust-lexical-write-integer-1.0.6
                           rust-libc-0.2.191
                           rust-libloading-0.8.9
                           rust-libm-0.2.16
                           rust-libredox-0.1.25
                           rust-libsqlite3-sys-0.40.0
                           rust-linebender-resource-handle-0.1.1
                           rust-linux-raw-sys-0.4.15
                           rust-linux-raw-sys-0.12.1
                           rust-litemap-0.8.3
                           rust-litrs-1.1.0
                           rust-lock-api-0.4.14
                           rust-log-0.4.35
                           rust-lru-slab-0.1.3
                           rust-mac-notification-sys-0.6.16
                           rust-mac-address-1.2.2
                           rust-mailparse-0.19.0
                           rust-matchers-0.2.0
                           rust-matchit-0.8.4
                           rust-md-5-0.11.0
                           rust-memchr-2.8.4
                           rust-memmap2-0.9.12
                           rust-memoffset-0.9.1
                           rust-mime-0.3.18
                           rust-minimal-lexical-0.2.1
                           rust-miniz-oxide-0.8.9
                           rust-miniz-oxide-0.9.1
                           rust-mio-1.2.6
                           rust-moxcms-0.8.2
                           rust-multiversion-no-op-1.0.0
                           rust-naga-30.0.2
                           rust-naga-types-30.0.2
                           rust-ndk-0.9.0
                           rust-ndk-context-0.1.1
                           rust-ndk-sys-0.6.0+11769913
                           rust-nix-0.32.0
                           rust-nohash-hasher-0.2.0
                           rust-nom-7.1.3
                           rust-nom-8.0.0
                           rust-notify-rust-4.19.1
                           rust-num-0.4.3
                           rust-num-bigint-0.4.8
                           rust-num-bigint-0.5.1
                           rust-num-complex-0.4.6
                           rust-num-conv-0.2.2
                           rust-num-integer-0.1.47
                           rust-num-iter-0.1.46
                           rust-num-rational-0.4.2
                           rust-num-traits-0.2.19
                           rust-num-enum-0.7.6
                           rust-num-enum-derive-0.7.6
                           rust-objc-sys-0.3.5
                           rust-objc2-0.5.3
                           rust-objc2-0.6.5
                           rust-objc2-app-kit-0.2.2
                           rust-objc2-app-kit-0.3.2
                           rust-objc2-cloud-kit-0.2.2
                           rust-objc2-contacts-0.2.2
                           rust-objc2-core-data-0.2.2
                           rust-objc2-core-foundation-0.3.2
                           rust-objc2-core-graphics-0.3.2
                           rust-objc2-core-image-0.2.2
                           rust-objc2-core-location-0.2.2
                           rust-objc2-encode-4.1.0
                           rust-objc2-foundation-0.2.2
                           rust-objc2-foundation-0.3.2
                           rust-objc2-io-surface-0.3.2
                           rust-objc2-link-presentation-0.2.2
                           rust-objc2-metal-0.2.2
                           rust-objc2-quartz-core-0.2.2
                           rust-objc2-symbols-0.2.2
                           rust-objc2-system-configuration-0.3.2
                           rust-objc2-ui-kit-0.2.2
                           rust-objc2-ui-kit-0.3.2
                           rust-objc2-uniform-type-identifiers-0.2.2
                           rust-objc2-user-notifications-0.2.2
                           rust-oid-registry-0.8.1
                           rust-once-cell-1.21.4
                           rust-once-cell-polyfill-1.70.2
                           rust-openssl-probe-0.2.2
                           rust-orbclient-0.3.55
                           rust-ordered-float-4.6.0
                           rust-ordered-stream-0.2.1
                           rust-os-pipe-1.2.4
                           rust-ouroboros-0.18.5
                           rust-ouroboros-macro-0.18.5
                           rust-parking-2.2.1
                           rust-parking-lot-0.12.5
                           rust-parking-lot-core-0.9.12
                           rust-pem-4.0.1
                           rust-peniko-0.6.1
                           rust-percent-encoding-2.3.2
                           rust-petgraph-0.8.3
                           rust-pgvector-0.4.2
                           rust-pin-project-1.2.0
                           rust-pin-project-internal-1.2.0
                           rust-pin-project-lite-0.2.19
                           rust-pin-utils-0.1.1
                           rust-pkg-config-0.3.34
                           rust-plain-0.2.3
                           rust-pluralizer-0.5.0
                           rust-png-0.18.1
                           rust-polling-3.12.0
                           rust-polycool-0.4.0
                           rust-portable-atomic-1.15.0
                           rust-portable-atomic-util-0.2.8
                           rust-potential-utf-0.1.6
                           rust-powerfmt-0.2.1
                           rust-ppv-lite86-0.2.21
                           rust-proc-macro-crate-3.5.0
                           rust-proc-macro2-1.0.107
                           rust-proc-macro2-diagnostics-0.10.1
                           rust-profiling-1.0.18
                           rust-pxfm-0.2.2
                           rust-quick-error-2.0.1
                           rust-quick-xml-0.41.0
                           rust-quinn-0.11.12
                           rust-quinn-proto-0.11.19
                           rust-quinn-udp-0.5.16
                           rust-quote-1.0.47
                           rust-quoted-printable-0.5.2
                           rust-r-efi-5.3.0
                           rust-r-efi-7.2.0
                           rust-rand-0.8.8
                           rust-rand-0.9.5
                           rust-rand-0.10.5
                           rust-rand-chacha-0.3.1
                           rust-rand-chacha-0.9.0
                           rust-rand-core-0.6.4
                           rust-rand-core-0.9.5
                           rust-rand-core-0.10.1
                           rust-rand-pcg-0.10.3
                           rust-raw-window-handle-0.6.2
                           rust-rcgen-0.14.12
                           rust-read-fonts-0.46.0
                           rust-redox-syscall-0.4.1
                           rust-redox-syscall-0.5.18
                           rust-redox-syscall-0.9.5
                           rust-regex-1.13.2
                           rust-regex-automata-0.4.19
                           rust-regex-syntax-0.8.12
                           rust-renderdoc-sys-1.1.0
                           rust-reqwest-0.12.28
                           rust-ring-0.17.14
                           rust-rpassword-7.5.5
                           rust-rtoolbox-0.0.6
                           rust-rust-decimal-1.43.0
                           rust-rustc-hash-1.1.0
                           rust-rustc-hash-2.1.5
                           rust-rustc-version-0.4.1
                           rust-rusticata-macros-4.1.0
                           rust-rustix-0.38.44
                           rust-rustix-1.1.6
                           rust-rustls-0.23.49
                           rust-rustls-native-certs-0.8.5
                           rust-rustls-pemfile-2.2.0
                           rust-rustls-pki-types-1.16.0
                           rust-rustls-webpki-0.103.17
                           rust-rustversion-1.0.23
                           rust-ryu-1.0.23
                           rust-schannel-0.1.31
                           rust-scoped-tls-1.0.1
                           rust-scopeguard-1.2.0
                           rust-sea-bae-0.2.2
                           rust-sea-orm-2.0.4
                           rust-sea-orm-arrow-2.0.0-rc.5
                           rust-sea-orm-cli-2.0.4
                           rust-sea-orm-macros-2.0.4
                           rust-sea-orm-migration-2.0.4
                           rust-sea-query-1.0.2
                           rust-sea-query-derive-1.0.0
                           rust-sea-query-sqlx-0.9.1
                           rust-sea-schema-0.18.1
                           rust-sea-schema-derive-0.3.0
                           rust-secrecy-0.10.3
                           rust-secret-service-6.0.0
                           rust-security-framework-3.7.0
                           rust-security-framework-sys-2.17.0
                           rust-self-cell-1.3.0
                           rust-semver-1.0.28
                           rust-send-wrapper-0.6.0
                           rust-serde-1.0.230
                           rust-serde-core-1.0.230
                           rust-serde-derive-1.0.230
                           rust-serde-json-1.0.157
                           rust-serde-path-to-error-0.1.20
                           rust-serde-repr-0.1.21
                           rust-serde-spanned-1.1.3
                           rust-serde-urlencoded-0.7.1
                           rust-sha1-0.11.0
                           rust-sha2-0.11.3
                           rust-sharded-slab-0.1.7
                           rust-shlex-2.0.1
                           rust-signal-hook-registry-1.4.9
                           rust-simd-adler32-0.3.10
                           rust-simd-cesu8-1.2.1
                           rust-simdutf8-0.1.5
                           rust-skrifa-0.49.0
                           rust-slab-0.4.12
                           rust-slotmap-1.1.1
                           rust-smallvec-1.16.6
                           rust-smithay-client-toolkit-0.19.2
                           rust-smol-str-0.2.2
                           rust-socket2-0.6.7
                           rust-spin-0.9.9
                           rust-sqlx-0.9.1
                           rust-sqlx-core-0.9.1
                           rust-sqlx-macros-0.9.1
                           rust-sqlx-macros-core-0.9.1
                           rust-sqlx-mysql-0.9.1
                           rust-sqlx-postgres-0.9.1
                           rust-sqlx-sqlite-0.9.1
                           rust-stable-deref-trait-1.2.1
                           rust-static-assertions-1.1.0
                           rust-stop-token-0.7.0
                           rust-stringprep-0.1.5
                           rust-strsim-0.11.1
                           rust-strum-0.28.0
                           rust-subtle-2.6.1
                           rust-syn-2.0.119
                           rust-syn-3.0.10
                           rust-sync-wrapper-1.0.3
                           rust-synstructure-0.13.2
                           rust-synstructure-0.14.0
                           rust-tauri-winrt-notification-0.8.1
                           rust-tempfile-3.27.0
                           rust-termcolor-1.4.1
                           rust-thiserror-1.0.69
                           rust-thiserror-2.0.21
                           rust-thiserror-impl-1.0.69
                           rust-thiserror-impl-2.0.21
                           rust-thread-local-1.1.10
                           rust-tiff-0.11.3
                           rust-time-0.3.55
                           rust-time-core-0.1.9
                           rust-time-macros-0.2.32
                           rust-tiny-keccak-2.0.2
                           rust-tinystr-0.8.5
                           rust-tinyvec-1.13.3
                           rust-tokio-1.54.2
                           rust-tokio-macros-2.7.2
                           rust-tokio-rustls-0.26.6
                           rust-tokio-stream-0.1.19
                           rust-toml-1.2.3+spec-1.1.0
                           rust-toml-datetime-1.1.3+spec-1.1.0
                           rust-toml-edit-0.25.21+spec-1.1.0
                           rust-toml-parser-1.1.7+spec-1.1.0
                           rust-toml-writer-1.2.0+spec-1.1.0
                           rust-tower-0.5.3
                           rust-tower-http-0.6.11
                           rust-tower-layer-0.3.3
                           rust-tower-service-0.3.3
                           rust-tracing-0.1.45
                           rust-tracing-attributes-0.1.32
                           rust-tracing-core-0.1.37
                           rust-tracing-subscriber-0.3.24
                           rust-tree-magic-mini-3.2.2
                           rust-try-lock-0.2.5
                           rust-type-map-0.5.1
                           rust-typenum-1.20.1
                           rust-uds-windows-1.2.1
                           rust-unicode-bidi-0.3.18
                           rust-unicode-general-category-1.1.0
                           rust-unicode-ident-1.0.27
                           rust-unicode-normalization-0.1.26
                           rust-unicode-properties-0.1.5
                           rust-unicode-segmentation-1.14.0
                           rust-unicode-width-0.2.3
                           rust-unicode-xid-0.2.6
                           rust-untrusted-0.9.0
                           rust-url-2.5.9
                           rust-utf8-iter-1.1.0
                           rust-utf8parse-0.2.2
                           rust-utf-types-1.0.0
                           rust-uuid-1.29.3
                           rust-vcpkg-0.2.15
                           rust-vello-common-0.4.0
                           rust-vello-cpu-0.4.0
                           rust-version-check-0.9.5
                           rust-want-0.3.2
                           rust-wasi-0.11.1+wasi-snapshot-preview1
                           rust-wasip2-1.0.4+wasi-0.2.12
                           rust-wasm-bindgen-0.2.130
                           rust-wasm-bindgen-futures-0.4.80
                           rust-wasm-bindgen-macro-0.2.130
                           rust-wasm-bindgen-macro-support-0.2.130
                           rust-wasm-bindgen-shared-0.2.130
                           rust-wayland-backend-0.3.17
                           rust-wayland-client-0.31.15
                           rust-wayland-csd-frame-0.3.0
                           rust-wayland-cursor-0.31.14
                           rust-wayland-protocols-0.32.13
                           rust-wayland-protocols-plasma-0.3.12
                           rust-wayland-protocols-wlr-0.3.12
                           rust-wayland-scanner-0.31.11
                           rust-wayland-sys-0.31.11
                           rust-web-sys-0.3.107
                           rust-web-time-1.1.0
                           rust-webpki-roots-1.0.12
                           rust-weezl-0.1.12
                           rust-wgpu-30.0.2
                           rust-wgpu-core-30.0.2
                           rust-wgpu-core-deps-windows-linux-android-30.0.2
                           rust-wgpu-hal-30.0.2
                           rust-wgpu-naga-bridge-30.0.2
                           rust-wgpu-types-30.0.2
                           rust-whoami-2.1.3
                           rust-winapi-util-0.1.11
                           rust-windows-0.62.2
                           rust-windows-collections-0.3.2
                           rust-windows-core-0.62.2
                           rust-windows-future-0.3.2
                           rust-windows-implement-0.60.2
                           rust-windows-interface-0.59.3
                           rust-windows-link-0.2.1
                           rust-windows-link-0.100.0
                           rust-windows-link-0.101.0
                           rust-windows-numerics-0.3.1
                           rust-windows-result-0.4.1
                           rust-windows-strings-0.5.1
                           rust-windows-sys-0.52.0
                           rust-windows-sys-0.61.2
                           rust-windows-sys-0.101.0
                           rust-windows-targets-0.52.6
                           rust-windows-threading-0.2.1
                           rust-windows-version-0.1.7
                           rust-windows-aarch64-gnullvm-0.52.6
                           rust-windows-aarch64-msvc-0.52.6
                           rust-windows-i686-gnu-0.52.6
                           rust-windows-i686-gnullvm-0.52.6
                           rust-windows-i686-msvc-0.52.6
                           rust-windows-x86-64-gnu-0.52.6
                           rust-windows-x86-64-gnullvm-0.52.6
                           rust-windows-x86-64-msvc-0.52.6
                           rust-winit-0.30.13
                           rust-winnow-1.0.5
                           rust-wit-bindgen-0.57.1
                           rust-wl-clipboard-rs-0.9.5
                           rust-writeable-0.6.4
                           rust-x11-dl-2.21.0
                           rust-x11rb-0.13.2
                           rust-x11rb-protocol-0.13.2
                           rust-x509-parser-0.18.1
                           rust-xcursor-0.3.12
                           rust-xkbcommon-dl-0.4.2
                           rust-xkeysym-0.2.1
                           rust-xml-rs-0.8.29
                           rust-yansi-1.0.1
                           rust-yasna-0.6.0
                           rust-yoke-0.8.4
                           rust-yoke-derive-0.8.4
                           rust-zbus-6.8.0
                           rust-zbus-macros-6.8.0
                           rust-zbus-utils-6.2.0
                           rust-zcheapstr-1.4.0
                           rust-zerocopy-0.8.66
                           rust-zerocopy-derive-0.8.66
                           rust-zerofrom-0.1.8
                           rust-zerofrom-derive-0.1.8
                           rust-zeroize-1.9.2
                           rust-zeroize-derive-1.5.0
                           rust-zerotrie-0.2.5
                           rust-zerovec-0.11.9
                           rust-zerovec-derive-0.11.7
                           rust-zlib-rs-0.6.9
                           rust-zmij-1.0.23
                           rust-zocket-0.2.1
                           rust-zruntime-0.2.5
                           rust-zune-core-0.5.5
                           rust-zune-jpeg-0.5.17))
 (rust-imapcacheproxy =>
                      (list rust-abnf-core-0.6.1
                            rust-accesskit-0.25.2
                            rust-adler2-2.0.1
                            rust-ahash-0.8.17
                            rust-aho-corasick-1.1.5
                            rust-aliasable-0.1.3
                            rust-allocator-api2-0.2.22
                            rust-android-activity-0.6.2
                            rust-android-system-properties-0.1.7
                            rust-anstream-1.0.1
                            rust-anstyle-1.0.15
                            rust-anstyle-parse-1.0.1
                            rust-anstyle-query-1.1.6
                            rust-anstyle-wincon-3.0.12
                            rust-anyhow-1.0.105
                            rust-arboard-3.7.0
                            rust-arrayvec-0.7.9
                            rust-arrow-60.2.0
                            rust-arrow-arith-60.2.0
                            rust-arrow-array-60.2.0
                            rust-arrow-buffer-60.2.0
                            rust-arrow-cast-60.2.0
                            rust-arrow-cmp-60.2.0
                            rust-arrow-data-60.2.0
                            rust-arrow-ord-60.2.0
                            rust-arrow-row-60.2.0
                            rust-arrow-schema-60.2.0
                            rust-arrow-select-60.2.0
                            rust-arrow-string-60.2.0
                            rust-as-raw-xcb-connection-1.0.1
                            rust-asn1-rs-0.7.2
                            rust-asn1-rs-derive-0.6.0
                            rust-asn1-rs-impl-0.2.0
                            rust-async-channel-1.9.0
                            rust-async-channel-2.5.0
                            rust-async-compression-0.4.54
                            rust-async-imap-0.12.0
                            rust-async-stream-0.3.6
                            rust-async-stream-impl-0.3.6
                            rust-async-trait-0.1.92
                            rust-atoi-2.0.0
                            rust-atoi-3.1.1
                            rust-atomic-waker-1.1.2
                            rust-autocfg-1.5.2
                            rust-axum-0.8.9
                            rust-axum-core-0.5.6
                            rust-base64-0.22.1
                            rust-base64-0.23.1
                            rust-bigdecimal-0.4.11
                            rust-bit-set-0.10.0
                            rust-bit-vec-0.9.1
                            rust-bitflags-1.3.2
                            rust-bitflags-2.13.2
                            rust-block-buffer-0.12.2
                            rust-block2-0.5.1
                            rust-block2-0.6.2
                            rust-borsh-1.9.0
                            rust-borsh-derive-1.9.0
                            rust-bounded-static-0.8.0
                            rust-bounded-static-derive-0.8.0
                            rust-bumpalo-3.20.4
                            rust-bytemuck-1.25.2
                            rust-bytemuck-derive-1.12.1
                            rust-byteorder-1.5.1
                            rust-byteorder-lite-0.1.0
                            rust-bytes-1.12.2
                            rust-calloop-0.13.0
                            rust-calloop-wayland-source-0.3.0
                            rust-cc-1.14.0
                            rust-cfg-if-1.0.5
                            rust-cfg-aliases-0.2.2
                            rust-cgl-0.3.2
                            rust-chacha20-0.10.2
                            rust-charset-0.1.5
                            rust-chrono-0.4.46
                            rust-clap-4.6.10
                            rust-clap-builder-4.6.10
                            rust-clap-derive-4.6.9
                            rust-clap-lex-1.1.2
                            rust-clipboard-win-5.5.0
                            rust-cmov-0.5.4
                            rust-codespan-reporting-0.13.1
                            rust-color-0.3.3
                            rust-colorchoice-1.0.6
                            rust-compression-codecs-0.4.49
                            rust-compression-core-0.4.34
                            rust-concurrent-queue-2.5.0
                            rust-const-random-0.1.20
                            rust-const-random-macro-0.1.18
                            rust-core-foundation-0.9.4
                            rust-core-foundation-0.10.1
                            rust-core-foundation-sys-0.8.7
                            rust-core-graphics-0.23.2
                            rust-core-graphics-types-0.1.3
                            rust-core-detect-1.0.0
                            rust-cpufeatures-0.3.2
                            rust-crc-3.4.0
                            rust-crc-catalog-2.5.0
                            rust-crc32fast-1.5.6
                            rust-crossbeam-queue-0.3.14
                            rust-crossbeam-utils-0.8.23
                            rust-crunchy-0.2.4
                            rust-crypto-common-0.2.2
                            rust-ctutils-0.4.9
                            rust-cursor-icon-1.2.0
                            rust-darling-0.20.11
                            rust-darling-core-0.20.11
                            rust-darling-macro-0.20.11
                            rust-data-encoding-2.11.1
                            rust-der-parser-10.0.0
                            rust-deranged-0.5.9
                            rust-derive-where-1.7.0
                            rust-derive-more-2.1.1
                            rust-derive-more-impl-2.1.1
                            rust-digest-0.11.3
                            rust-dispatch-0.2.0
                            rust-dispatch2-0.3.1
                            rust-displaydoc-0.2.7
                            rust-dlib-0.5.3
                            rust-document-features-0.2.12
                            rust-dotenvy-0.15.7
                            rust-downcast-rs-1.2.1
                            rust-dpi-0.1.2
                            rust-ecolor-0.38.1
                            rust-eframe-0.38.1
                            rust-egui-0.38.1
                            rust-egui-wgpu-0.38.1
                            rust-egui-winit-0.38.1
                            rust-egui-glow-0.38.1
                            rust-either-1.19.0
                            rust-emath-0.38.1
                            rust-encoding-rs-0.8.44
                            rust-endi-1.1.1
                            rust-env-logger-0.10.2
                            rust-epaint-0.38.1
                            rust-epaint-default-fonts-0.38.1
                            rust-equivalent-1.0.3
                            rust-errno-0.3.15
                            rust-error-code-3.4.0
                            rust-etcetera-0.11.0
                            rust-euclid-0.22.14
                            rust-event-listener-2.5.3
                            rust-event-listener-5.4.2
                            rust-event-listener-strategy-0.5.4
                            rust-fastrand-2.5.0
                            rust-fax-0.2.7
                            rust-fdeflate-0.3.7
                            rust-fearless-simd-1.3.0
                            rust-fearless-simd-macros-0.1.0
                            rust-find-msvc-tools-0.1.18
                            rust-fixedbitset-0.5.9
                            rust-flate2-1.1.11
                            rust-flume-0.12.0
                            rust-fnv-1.0.7
                            rust-foldhash-0.1.5
                            rust-foldhash-0.2.0
                            rust-font-types-0.12.7
                            rust-foreign-types-0.5.0
                            rust-foreign-types-macros-0.2.4
                            rust-foreign-types-shared-0.3.1
                            rust-form-urlencoded-1.2.3
                            rust-futures-channel-0.3.34
                            rust-futures-core-0.3.34
                            rust-futures-executor-0.3.34
                            rust-futures-intrusive-0.5.0
                            rust-futures-io-0.3.34
                            rust-futures-lite-2.7.0
                            rust-futures-macro-0.3.34
                            rust-futures-sink-0.3.34
                            rust-futures-task-0.3.34
                            rust-futures-util-0.3.34
                            rust-generic-array-0.14.7
                            rust-gethostname-1.1.0
                            rust-getrandom-0.2.17
                            rust-getrandom-0.3.4
                            rust-getrandom-0.4.4
                            rust-gl-generator-0.14.0
                            rust-glifo-0.5.0
                            rust-glob-0.3.4
                            rust-glow-0.17.0
                            rust-glutin-0.32.3
                            rust-glutin-winit-0.5.0
                            rust-glutin-egl-sys-0.7.1
                            rust-glutin-glx-sys-0.6.1
                            rust-glutin-wgl-sys-0.6.1
                            rust-guillotiere-0.7.0
                            rust-half-2.7.1
                            rust-harfrust-0.15.0
                            rust-hashbrown-0.15.5
                            rust-hashbrown-0.16.1
                            rust-hashbrown-0.17.2
                            rust-hashlink-0.11.1
                            rust-heck-0.4.1
                            rust-heck-0.5.0
                            rust-hermit-abi-0.5.3
                            rust-hex-0.4.3
                            rust-hkdf-0.13.0
                            rust-hmac-0.13.0
                            rust-http-1.6.0
                            rust-http-body-1.1.0
                            rust-http-body-util-0.1.5
                            rust-httparse-1.10.1
                            rust-httpdate-1.0.4
                            rust-humantime-2.4.0
                            rust-hybrid-array-0.4.16
                            rust-hyper-1.13.1
                            rust-hyper-rustls-0.27.11
                            rust-hyper-util-0.1.22
                            rust-iana-time-zone-0.1.65
                            rust-iana-time-zone-haiku-0.1.2
                            rust-icu-collections-2.4.0
                            rust-icu-locale-core-2.4.0
                            rust-icu-normalizer-2.4.0
                            rust-icu-normalizer-data-2.4.0
                            rust-icu-properties-2.4.0
                            rust-icu-properties-data-2.4.0
                            rust-icu-provider-2.4.0
                            rust-ident-case-1.0.1
                            rust-idna-1.1.0
                            rust-idna-adapter-1.2.2
                            rust-image-0.25.10
                            rust-imap-codec-2.0.0-alpha.10
                            rust-imap-proto-0.17.0
                            rust-imap-types-2.0.0-alpha.8
                            rust-indexmap-2.15.0
                            rust-indoc-2.0.8
                            rust-ipnet-2.12.3
                            rust-is-terminal-0.4.17
                            rust-is-terminal-polyfill-1.70.2
                            rust-itertools-0.14.0
                            rust-itertools-0.15.0
                            rust-itoa-1.0.19
                            rust-jni-0.22.5
                            rust-jni-macros-0.22.5
                            rust-jni-sys-0.3.1
                            rust-jni-sys-0.4.1
                            rust-jni-sys-macros-0.4.1
                            rust-jobserver-0.1.36
                            rust-js-sys-0.3.107
                            rust-khronos-api-3.1.0
                            rust-kurbo-0.13.2
                            rust-lazy-static-1.5.1
                            rust-lexical-core-1.0.6
                            rust-lexical-parse-float-1.0.6
                            rust-lexical-parse-integer-1.0.6
                            rust-lexical-util-1.0.7
                            rust-lexical-write-float-1.0.6
                            rust-lexical-write-integer-1.0.6
                            rust-libc-0.2.191
                            rust-libloading-0.8.9
                            rust-libm-0.2.16
                            rust-libredox-0.1.25
                            rust-libsqlite3-sys-0.40.0
                            rust-linebender-resource-handle-0.1.1
                            rust-linux-raw-sys-0.4.15
                            rust-linux-raw-sys-0.12.1
                            rust-litemap-0.8.3
                            rust-litrs-1.1.0
                            rust-lock-api-0.4.14
                            rust-log-0.4.35
                            rust-lru-slab-0.1.3
                            rust-mac-notification-sys-0.6.16
                            rust-mac-address-1.2.2
                            rust-mailparse-0.19.0
                            rust-matchers-0.2.0
                            rust-matchit-0.8.4
                            rust-md-5-0.11.0
                            rust-memchr-2.8.4
                            rust-memmap2-0.9.12
                            rust-memoffset-0.9.1
                            rust-mime-0.3.18
                            rust-minimal-lexical-0.2.1
                            rust-miniz-oxide-0.8.9
                            rust-miniz-oxide-0.9.1
                            rust-mio-1.2.6
                            rust-moxcms-0.8.2
                            rust-multiversion-no-op-1.0.0
                            rust-naga-30.0.2
                            rust-naga-types-30.0.2
                            rust-ndk-0.9.0
                            rust-ndk-context-0.1.1
                            rust-ndk-sys-0.6.0+11769913
                            rust-nix-0.32.0
                            rust-nohash-hasher-0.2.0
                            rust-nom-7.1.3
                            rust-nom-8.0.0
                            rust-notify-rust-4.19.1
                            rust-num-bigint-0.4.8
                            rust-num-bigint-0.5.1
                            rust-num-complex-0.4.6
                            rust-num-conv-0.2.2
                            rust-num-integer-0.1.47
                            rust-num-traits-0.2.19
                            rust-num-enum-0.7.6
                            rust-num-enum-derive-0.7.6
                            rust-objc-sys-0.3.5
                            rust-objc2-0.5.3
                            rust-objc2-0.6.5
                            rust-objc2-app-kit-0.2.2
                            rust-objc2-app-kit-0.3.2
                            rust-objc2-cloud-kit-0.2.2
                            rust-objc2-contacts-0.2.2
                            rust-objc2-core-data-0.2.2
                            rust-objc2-core-foundation-0.3.2
                            rust-objc2-core-graphics-0.3.2
                            rust-objc2-core-image-0.2.2
                            rust-objc2-core-location-0.2.2
                            rust-objc2-encode-4.1.0
                            rust-objc2-foundation-0.2.2
                            rust-objc2-foundation-0.3.2
                            rust-objc2-io-surface-0.3.2
                            rust-objc2-link-presentation-0.2.2
                            rust-objc2-metal-0.2.2
                            rust-objc2-quartz-core-0.2.2
                            rust-objc2-symbols-0.2.2
                            rust-objc2-system-configuration-0.3.2
                            rust-objc2-ui-kit-0.2.2
                            rust-objc2-ui-kit-0.3.2
                            rust-objc2-uniform-type-identifiers-0.2.2
                            rust-objc2-user-notifications-0.2.2
                            rust-oid-registry-0.8.1
                            rust-once-cell-1.21.4
                            rust-once-cell-polyfill-1.70.2
                            rust-openssl-probe-0.2.2
                            rust-orbclient-0.3.55
                            rust-ordered-float-4.6.0
                            rust-ordered-stream-0.2.1
                            rust-os-pipe-1.2.4
                            rust-ouroboros-0.18.5
                            rust-ouroboros-macro-0.18.5
                            rust-parking-2.2.1
                            rust-parking-lot-0.12.5
                            rust-parking-lot-core-0.9.12
                            rust-pem-4.0.1
                            rust-peniko-0.6.1
                            rust-percent-encoding-2.3.2
                            rust-petgraph-0.8.3
                            rust-pgvector-0.4.2
                            rust-pin-project-1.2.0
                            rust-pin-project-internal-1.2.0
                            rust-pin-project-lite-0.2.19
                            rust-pin-utils-0.1.1
                            rust-pkg-config-0.3.34
                            rust-plain-0.2.3
                            rust-pluralizer-0.5.0
                            rust-png-0.18.1
                            rust-polling-3.12.0
                            rust-polycool-0.4.0
                            rust-portable-atomic-1.15.0
                            rust-portable-atomic-util-0.2.8
                            rust-potential-utf-0.1.6
                            rust-powerfmt-0.2.1
                            rust-ppv-lite86-0.2.21
                            rust-proc-macro-crate-3.5.0
                            rust-proc-macro2-1.0.107
                            rust-proc-macro2-diagnostics-0.10.1
                            rust-profiling-1.0.18
                            rust-pxfm-0.2.2
                            rust-quick-error-2.0.1
                            rust-quick-xml-0.41.0
                            rust-quinn-0.11.12
                            rust-quinn-proto-0.11.19
                            rust-quinn-udp-0.5.16
                            rust-quote-1.0.47
                            rust-quoted-printable-0.5.2
                            rust-r-efi-5.3.0
                            rust-r-efi-7.2.0
                            rust-rand-0.8.8
                            rust-rand-0.9.5
                            rust-rand-0.10.5
                            rust-rand-chacha-0.3.1
                            rust-rand-chacha-0.9.0
                            rust-rand-core-0.6.4
                            rust-rand-core-0.9.5
                            rust-rand-core-0.10.1
                            rust-rand-pcg-0.10.3
                            rust-raw-window-handle-0.6.2
                            rust-rcgen-0.14.12
                            rust-read-fonts-0.46.0
                            rust-redox-syscall-0.4.1
                            rust-redox-syscall-0.5.18
                            rust-redox-syscall-0.9.5
                            rust-regex-1.13.2
                            rust-regex-automata-0.4.19
                            rust-regex-syntax-0.8.12
                            rust-renderdoc-sys-1.1.0
                            rust-reqwest-0.12.28
                            rust-ring-0.17.14
                            rust-rpassword-7.5.5
                            rust-rtoolbox-0.0.6
                            rust-rust-decimal-1.43.0
                            rust-rustc-hash-1.1.0
                            rust-rustc-hash-2.1.5
                            rust-rustc-version-0.4.1
                            rust-rusticata-macros-4.1.0
                            rust-rustix-0.38.44
                            rust-rustix-1.1.6
                            rust-rustls-0.23.49
                            rust-rustls-native-certs-0.8.5
                            rust-rustls-pemfile-2.2.0
                            rust-rustls-pki-types-1.16.0
                            rust-rustls-webpki-0.103.17
                            rust-rustversion-1.0.23
                            rust-ryu-1.0.23
                            rust-schannel-0.1.31
                            rust-scoped-tls-1.0.1
                            rust-scopeguard-1.2.0
                            rust-sea-bae-0.2.2
                            rust-sea-orm-2.0.4
                            rust-sea-orm-arrow-2.0.0-rc.5
                            rust-sea-orm-cli-2.0.4
                            rust-sea-orm-macros-2.0.4
                            rust-sea-orm-migration-2.0.4
                            rust-sea-query-1.0.2
                            rust-sea-query-derive-1.0.0
                            rust-sea-query-sqlx-0.9.1
                            rust-sea-schema-0.18.1
                            rust-sea-schema-derive-0.3.0
                            rust-secrecy-0.10.3
                            rust-security-framework-3.7.0
                            rust-security-framework-sys-2.17.0
                            rust-self-cell-1.3.0
                            rust-semver-1.0.28
                            rust-send-wrapper-0.6.0
                            rust-serde-1.0.230
                            rust-serde-core-1.0.230
                            rust-serde-derive-1.0.230
                            rust-serde-json-1.0.157
                            rust-serde-path-to-error-0.1.20
                            rust-serde-repr-0.1.21
                            rust-serde-spanned-1.1.3
                            rust-serde-urlencoded-0.7.1
                            rust-sha1-0.11.0
                            rust-sha2-0.11.3
                            rust-sharded-slab-0.1.7
                            rust-shlex-2.0.1
                            rust-signal-hook-registry-1.4.9
                            rust-simd-adler32-0.3.10
                            rust-simd-cesu8-1.2.1
                            rust-simdutf8-0.1.5
                            rust-skrifa-0.49.0
                            rust-slab-0.4.12
                            rust-slotmap-1.1.1
                            rust-smallvec-1.16.6
                            rust-smithay-client-toolkit-0.19.2
                            rust-smol-str-0.2.2
                            rust-socket2-0.6.7
                            rust-spin-0.9.9
                            rust-sqlx-0.9.1
                            rust-sqlx-core-0.9.1
                            rust-sqlx-macros-0.9.1
                            rust-sqlx-macros-core-0.9.1
                            rust-sqlx-mysql-0.9.1
                            rust-sqlx-postgres-0.9.1
                            rust-sqlx-sqlite-0.9.1
                            rust-stable-deref-trait-1.2.1
                            rust-static-assertions-1.1.0
                            rust-stop-token-0.7.0
                            rust-stringprep-0.1.5
                            rust-strsim-0.11.1
                            rust-strum-0.28.0
                            rust-subtle-2.6.1
                            rust-syn-2.0.119
                            rust-syn-3.0.10
                            rust-sync-wrapper-1.0.3
                            rust-synstructure-0.13.2
                            rust-synstructure-0.14.0
                            rust-tauri-winrt-notification-0.8.1
                            rust-tempfile-3.27.0
                            rust-termcolor-1.4.1
                            rust-thiserror-1.0.69
                            rust-thiserror-2.0.21
                            rust-thiserror-impl-1.0.69
                            rust-thiserror-impl-2.0.21
                            rust-thread-local-1.1.10
                            rust-tiff-0.11.3
                            rust-time-0.3.55
                            rust-time-core-0.1.9
                            rust-time-macros-0.2.32
                            rust-tiny-keccak-2.0.2
                            rust-tinystr-0.8.5
                            rust-tinyvec-1.13.3
                            rust-tokio-1.54.2
                            rust-tokio-macros-2.7.2
                            rust-tokio-rustls-0.26.6
                            rust-tokio-stream-0.1.19
                            rust-toml-1.2.3+spec-1.1.0
                            rust-toml-datetime-1.1.3+spec-1.1.0
                            rust-toml-edit-0.25.21+spec-1.1.0
                            rust-toml-parser-1.1.7+spec-1.1.0
                            rust-toml-writer-1.2.0+spec-1.1.0
                            rust-tower-0.5.3
                            rust-tower-http-0.6.11
                            rust-tower-layer-0.3.3
                            rust-tower-service-0.3.3
                            rust-tracing-0.1.45
                            rust-tracing-attributes-0.1.32
                            rust-tracing-core-0.1.37
                            rust-tracing-subscriber-0.3.24
                            rust-tree-magic-mini-3.2.2
                            rust-try-lock-0.2.5
                            rust-type-map-0.5.1
                            rust-typenum-1.20.1
                            rust-uds-windows-1.2.1
                            rust-unicode-bidi-0.3.18
                            rust-unicode-general-category-1.1.0
                            rust-unicode-ident-1.0.27
                            rust-unicode-normalization-0.1.26
                            rust-unicode-properties-0.1.5
                            rust-unicode-segmentation-1.14.0
                            rust-unicode-width-0.2.3
                            rust-unicode-xid-0.2.6
                            rust-untrusted-0.9.0
                            rust-url-2.5.9
                            rust-utf8-iter-1.1.0
                            rust-utf8parse-0.2.2
                            rust-utf-types-1.0.0
                            rust-uuid-1.29.3
                            rust-vcpkg-0.2.15
                            rust-vello-common-0.4.0
                            rust-vello-cpu-0.4.0
                            rust-version-check-0.9.5
                            rust-want-0.3.2
                            rust-wasi-0.11.1+wasi-snapshot-preview1
                            rust-wasip2-1.0.4+wasi-0.2.12
                            rust-wasm-bindgen-0.2.130
                            rust-wasm-bindgen-futures-0.4.80
                            rust-wasm-bindgen-macro-0.2.130
                            rust-wasm-bindgen-macro-support-0.2.130
                            rust-wasm-bindgen-shared-0.2.130
                            rust-wayland-backend-0.3.17
                            rust-wayland-client-0.31.15
                            rust-wayland-csd-frame-0.3.0
                            rust-wayland-cursor-0.31.14
                            rust-wayland-protocols-0.32.13
                            rust-wayland-protocols-plasma-0.3.12
                            rust-wayland-protocols-wlr-0.3.12
                            rust-wayland-scanner-0.31.11
                            rust-wayland-sys-0.31.11
                            rust-web-sys-0.3.107
                            rust-web-time-1.1.0
                            rust-webpki-roots-1.0.12
                            rust-weezl-0.1.12
                            rust-wgpu-30.0.2
                            rust-wgpu-core-30.0.2
                            rust-wgpu-core-deps-windows-linux-android-30.0.2
                            rust-wgpu-hal-30.0.2
                            rust-wgpu-naga-bridge-30.0.2
                            rust-wgpu-types-30.0.2
                            rust-whoami-2.1.3
                            rust-winapi-util-0.1.11
                            rust-windows-0.62.2
                            rust-windows-collections-0.3.2
                            rust-windows-core-0.62.2
                            rust-windows-future-0.3.2
                            rust-windows-implement-0.60.2
                            rust-windows-interface-0.59.3
                            rust-windows-link-0.2.1
                            rust-windows-link-0.100.0
                            rust-windows-link-0.101.0
                            rust-windows-numerics-0.3.1
                            rust-windows-result-0.4.1
                            rust-windows-strings-0.5.1
                            rust-windows-sys-0.52.0
                            rust-windows-sys-0.61.2
                            rust-windows-sys-0.101.0
                            rust-windows-targets-0.52.6
                            rust-windows-threading-0.2.1
                            rust-windows-version-0.1.7
                            rust-windows-aarch64-gnullvm-0.52.6
                            rust-windows-aarch64-msvc-0.52.6
                            rust-windows-i686-gnu-0.52.6
                            rust-windows-i686-gnullvm-0.52.6
                            rust-windows-i686-msvc-0.52.6
                            rust-windows-x86-64-gnu-0.52.6
                            rust-windows-x86-64-gnullvm-0.52.6
                            rust-windows-x86-64-msvc-0.52.6
                            rust-winit-0.30.13
                            rust-winnow-1.0.5
                            rust-wit-bindgen-0.57.1
                            rust-wl-clipboard-rs-0.9.5
                            rust-writeable-0.6.4
                            rust-x11-dl-2.21.0
                            rust-x11rb-0.13.2
                            rust-x11rb-protocol-0.13.2
                            rust-x509-parser-0.18.1
                            rust-xcursor-0.3.12
                            rust-xkbcommon-dl-0.4.2
                            rust-xkeysym-0.2.1
                            rust-xml-rs-0.8.29
                            rust-yansi-1.0.1
                            rust-yasna-0.6.0
                            rust-yoke-0.8.4
                            rust-yoke-derive-0.8.4
                            rust-zbus-6.8.0
                            rust-zbus-macros-6.8.0
                            rust-zbus-utils-6.2.0
                            rust-zcheapstr-1.4.0
                            rust-zerocopy-0.8.66
                            rust-zerocopy-derive-0.8.66
                            rust-zerofrom-0.1.8
                            rust-zerofrom-derive-0.1.8
                            rust-zeroize-1.9.2
                            rust-zeroize-derive-1.5.0
                            rust-zerotrie-0.2.5
                            rust-zerovec-0.11.9
                            rust-zerovec-derive-0.11.7
                            rust-zlib-rs-0.6.9
                            rust-zmij-1.0.23
                            rust-zocket-0.2.1
                            rust-zruntime-0.2.5
                            rust-zune-core-0.5.5
                            rust-zune-jpeg-0.5.17))
 (rust-mpd-source =>
                  (list rust-bitflags-2.13.1
                        rust-bufstream-0.1.4
                        rust-byteorder-1.5.0
                        rust-cfg-if-1.0.4
                        rust-errno-0.3.14
                        rust-fastrand-2.5.0
                        rust-fxhash-0.2.1
                        rust-getrandom-0.4.3
                        rust-libc-0.2.189
                        rust-linux-raw-sys-0.12.1
                        rust-once-cell-1.21.4
                        rust-proc-macro2-1.0.107
                        rust-quote-1.0.47
                        rust-r-efi-6.0.0
                        rust-rustix-1.1.4
                        rust-serde-1.0.229
                        rust-serde-core-1.0.229
                        rust-serde-derive-1.0.229
                        rust-serde-repr-0.1.21
                        rust-syn-3.0.4
                        rust-tempfile-3.27.0
                        rust-unicode-ident-1.0.24
                        rust-windows-link-0.2.1
                        rust-windows-sys-0.61.2))
 (rust-usrhttpd =>
                (list rust-adler2-2.0.1
                      rust-aho-corasick-1.1.5
                      rust-android-system-properties-0.1.6
                      rust-anstream-1.0.0
                      rust-anstyle-1.0.14
                      rust-anstyle-parse-1.0.0
                      rust-anstyle-query-1.1.5
                      rust-anstyle-wincon-3.0.11
                      rust-anyhow-1.0.105
                      rust-atomic-waker-1.1.2
                      rust-autocfg-1.5.1
                      rust-base64-0.22.1
                      rust-bitflags-2.13.2
                      rust-block-buffer-0.10.4
                      rust-bumpalo-3.20.4
                      rust-bytes-1.12.2
                      rust-cc-1.11.3
                      rust-cfg-if-1.0.5
                      rust-chrono-0.4.45
                      rust-clap-4.6.10
                      rust-clap-builder-4.6.10
                      rust-clap-derive-4.6.9
                      rust-clap-lex-1.1.2
                      rust-colorchoice-1.0.5
                      rust-core-foundation-sys-0.8.7
                      rust-cpufeatures-0.2.17
                      rust-crc32fast-1.5.6
                      rust-crypto-common-0.1.7
                      rust-digest-0.10.7
                      rust-dirs-6.0.0
                      rust-dirs-sys-0.5.0
                      rust-displaydoc-0.2.7
                      rust-equivalent-1.0.3
                      rust-errno-0.3.15
                      rust-find-msvc-tools-0.1.15
                      rust-flate2-1.1.11
                      rust-fnv-1.0.7
                      rust-form-urlencoded-1.2.3
                      rust-futures-channel-0.3.34
                      rust-futures-core-0.3.34
                      rust-futures-macro-0.3.34
                      rust-futures-sink-0.3.34
                      rust-futures-task-0.3.34
                      rust-futures-util-0.3.34
                      rust-generic-array-0.14.7
                      rust-getopts-0.2.24
                      rust-getrandom-0.2.17
                      rust-h2-0.4.21
                      rust-hashbrown-0.17.2
                      rust-heck-0.5.0
                      rust-hex-0.4.3
                      rust-http-1.5.0
                      rust-http-body-1.1.0
                      rust-http-body-util-0.1.5
                      rust-httparse-1.10.1
                      rust-httpdate-1.0.3
                      rust-hyper-1.13.0
                      rust-hyper-util-0.1.21
                      rust-iana-time-zone-0.1.65
                      rust-iana-time-zone-haiku-0.1.2
                      rust-icu-collections-2.4.0
                      rust-icu-locale-core-2.4.0
                      rust-icu-normalizer-2.4.0
                      rust-icu-normalizer-data-2.4.0
                      rust-icu-properties-2.4.0
                      rust-icu-properties-data-2.4.0
                      rust-icu-provider-2.4.0
                      rust-idna-1.1.0
                      rust-idna-adapter-1.2.2
                      rust-indexmap-2.14.2
                      rust-is-terminal-polyfill-1.70.2
                      rust-itoa-1.0.19
                      rust-js-sys-0.3.107
                      rust-lazy-static-1.5.1
                      rust-libc-0.2.191
                      rust-libredox-0.1.25
                      rust-litemap-0.8.3
                      rust-lock-api-0.4.14
                      rust-log-0.4.35
                      rust-memchr-2.8.3
                      rust-mime-0.3.18
                      rust-mime-guess-2.0.5
                      rust-miniz-oxide-0.9.1
                      rust-mio-1.2.5
                      rust-nu-ansi-term-0.50.3
                      rust-num-traits-0.2.19
                      rust-once-cell-1.21.4
                      rust-once-cell-polyfill-1.70.2
                      rust-option-ext-0.2.0
                      rust-parking-lot-0.12.5
                      rust-parking-lot-core-0.9.12
                      rust-percent-encoding-2.3.2
                      rust-pin-project-lite-0.2.18
                      rust-potential-utf-0.1.6
                      rust-proc-macro2-1.0.107
                      rust-pulldown-cmark-0.9.6
                      rust-quote-1.0.47
                      rust-redox-syscall-0.5.18
                      rust-redox-users-0.5.3
                      rust-regex-1.13.2
                      rust-regex-automata-0.4.19
                      rust-regex-syntax-0.8.12
                      rust-ring-0.17.14
                      rust-rustls-0.22.4
                      rust-rustls-pemfile-2.2.0
                      rust-rustls-pki-types-1.16.0
                      rust-rustls-webpki-0.102.8
                      rust-rustversion-1.0.23
                      rust-scopeguard-1.2.0
                      rust-serde-1.0.229
                      rust-serde-core-1.0.229
                      rust-serde-derive-1.0.229
                      rust-serde-json-1.0.154
                      rust-serde-spanned-1.1.3
                      rust-sha1-0.10.7
                      rust-sharded-slab-0.1.7
                      rust-shell-words-1.1.1
                      rust-shellexpand-3.1.2
                      rust-shlex-2.0.1
                      rust-signal-hook-registry-1.4.8
                      rust-simd-adler32-0.3.10
                      rust-slab-0.4.12
                      rust-smallvec-1.16.6
                      rust-socket2-0.6.5
                      rust-stable-deref-trait-1.2.1
                      rust-strsim-0.11.1
                      rust-subtle-2.6.1
                      rust-syn-2.0.119
                      rust-syn-3.0.10
                      rust-synstructure-0.14.0
                      rust-thiserror-2.0.21
                      rust-thiserror-impl-2.0.21
                      rust-thread-local-1.1.10
                      rust-tinystr-0.8.5
                      rust-tokio-1.54.1
                      rust-tokio-macros-2.7.2
                      rust-tokio-rustls-0.25.0
                      rust-tokio-util-0.7.20
                      rust-toml-0.9.12+spec-1.1.0
                      rust-toml-datetime-0.7.5+spec-1.1.0
                      rust-toml-parser-1.1.7+spec-1.1.0
                      rust-toml-writer-1.2.0+spec-1.1.0
                      rust-tower-service-0.3.3
                      rust-tracing-0.1.44
                      rust-tracing-attributes-0.1.31
                      rust-tracing-core-0.1.36
                      rust-tracing-log-0.2.0
                      rust-tracing-subscriber-0.3.23
                      rust-try-lock-0.2.5
                      rust-typenum-1.20.1
                      rust-unicase-2.10.0
                      rust-unicode-ident-1.0.27
                      rust-unicode-width-0.2.3
                      rust-untrusted-0.9.0
                      rust-url-2.5.9
                      rust-urlencoding-2.1.3
                      rust-utf8-iter-1.1.0
                      rust-utf8parse-0.2.2
                      rust-utf-types-1.0.0
                      rust-valuable-0.1.1
                      rust-version-check-0.9.5
                      rust-want-0.3.2
                      rust-wasi-0.11.1+wasi-snapshot-preview1
                      rust-wasm-bindgen-0.2.130
                      rust-wasm-bindgen-macro-0.2.130
                      rust-wasm-bindgen-macro-support-0.2.130
                      rust-wasm-bindgen-shared-0.2.130
                      rust-windows-core-0.62.2
                      rust-windows-implement-0.60.2
                      rust-windows-interface-0.59.3
                      rust-windows-link-0.2.1
                      rust-windows-result-0.4.1
                      rust-windows-strings-0.5.1
                      rust-windows-sys-0.52.0
                      rust-windows-sys-0.61.2
                      rust-windows-targets-0.52.6
                      rust-windows-aarch64-gnullvm-0.52.6
                      rust-windows-aarch64-msvc-0.52.6
                      rust-windows-i686-gnu-0.52.6
                      rust-windows-i686-gnullvm-0.52.6
                      rust-windows-i686-msvc-0.52.6
                      rust-windows-x86-64-gnu-0.52.6
                      rust-windows-x86-64-gnullvm-0.52.6
                      rust-windows-x86-64-msvc-0.52.6
                      rust-winnow-0.7.15
                      rust-winnow-1.0.5
                      rust-writeable-0.6.4
                      rust-yoke-0.8.4
                      rust-yoke-derive-0.8.4
                      rust-zerofrom-0.1.8
                      rust-zerofrom-derive-0.1.8
                      rust-zeroize-1.9.2
                      rust-zerotrie-0.2.5
                      rust-zerovec-0.11.9
                      rust-zerovec-derive-0.11.7
                      rust-zlib-rs-0.6.9
                      rust-zmij-1.0.23)))
