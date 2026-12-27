
(define-library (chibi sxml-test)
  (import (scheme base) (chibi sxml) (chibi test))
  (export run-tests)
  (begin
    (define (run-tests)
      (test-begin "sxml")
      (test "<html><body><div><p>hello, world</p><br></div></body></html>"
          (sxml->xml '(*TOP* (html (body (div (p "hello, world") (br)))))))
      (test "<p>a &lt; b &amp; c</p>"
          (sxml->xml '(p "a < b & c")))
      (test "<script>if (a < b && c) { x = \"<hey>\"; }</script>"
          (sxml->xml '(script "if (a < b && c) { x = \"<hey>\"; }")))
      (test "<style>a > b { content: \"&\" }</style>"
          (sxml->xml '(style "a > b { content: \"&\" }")))
      (test "<script type=\"a&lt;b\">1 < 2 && 3</script>"
          (sxml->xml '(script (@ (type "a<b")) "1 < 2 && 3")))
      (test "<html><head><script>1 < 2</script></head><body><p>1 &lt; 2</p></body></html>"
          (sxml->xml '(html (head (script "1 < 2")) (body (p "1 < 2")))))
      (test "<script>1 < 2<b>raw</b></script>"
          (sxml->xml '(script "1 < 2" (@raw "<b>raw</b>"))))
      (test-end))))
