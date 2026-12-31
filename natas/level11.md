# How to solve
The hardest level so far...DAMN. In this level we need to break a XOR encryption and looking on the source code we see how its done, but we need to remember the XOR properties and one of them is really important and thats:
PLAINTEXT ^ KEY = CYPHERTEXT
CYPHERTEXT ^ PLAINTEXT = KEY
CYPHERTEXT ^ KEY = PLAINTEXT
And thats how we will pass this level, we need to change the json parameter `showpassowrd` to true, so we need to find the key that encrypts it, then encrypt a json with the value of `showpassword` set to true and the `data` is found in the header as a Cookie
# Commands used
First we need to find the key:

``` php
<?php
$cookie=base64_decode('EGAgHwQ1IxYYMSQYGSZxTUksPFVHYDEQCC0%2FGBlgaVVIJDURDSQ1VRY%3D');

function xor_encrypt($in) {
    $key = json_encode(array ( "showpassword"=>"no", "bgcolor"=>"#ffffff"));
    $text = $in;
    $outText = '';

    for($i=0;$i<strlen($text);$i++) {
        $outText .= $text[$i] ^ $key[$i % strlen($key)];
    }

    return $outText;
}

print xor_encrypt($cookie);
print "\n";
?>
```

and the key is the pattern found on the output:

``` txt
kBSwkBSwkBSwkBSwkBSwkBSwkBZ
```

so the key is kBSw

now we need to encrypt a new cookie with the `showpassword` set to true:

``` php
<?php
$data= array( "showpassword"=>"yes", "bgcolor"=>"#ffffff");

function xor_encrypt($in) {
    $key = 'kBSw';
    $text = $in;
    $outText = '';

    for($i=0;$i<strlen($text);$i++) {
        $outText .= $text[$i] ^ $key[$i % strlen($key)];
    }

    return $outText;
}

print base64_encode(xor_encrypt(json_encode($data)));
print "\n";
?>
```

so the new cookie is:

``` txt
EGAgHwQ1IxYYMSQYGSZxTUk7NgRJbnEVDCE8GwQwcU1JYTURDSQ1EUk/
```

now we just need to run a curl with the new cookie:

``` bash
./scripts/simple_curl_script.sh 11 VUMQDmuITOEHzhviLE5V0VG9cPMQkyxd Cookie: data=EGAgHwQ1IxYYMSQYGSZxTUk7NgRJbnEVDCE8GwQwcU1JYTURDSQ1EUk/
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
<script>var wechallinfo = { "level": "natas11", "pass": "VUMQDmuITOEHzhviLE5V0VG9cPMQkyxd" };</script></head>
<br />
<b>Warning</b>:  preg_match(): Allocation of JIT memory failed, PCRE JIT will be disabled. This is likely caused by security restrictions. Either grant PHP permission to allocate executable memory, or set pcre.jit=0 in <b>/var/www/natas/natas11/index.php</b> on line <b>34</b><br />

<h1>natas11</h1>
<div id="content">
<body style="background: #ffffff;">
Cookies are protected with XOR encryption<br/><br/>

The password for natas12 is EAGkE8uzFTxeoTT2mMst9Xy7PX6guEng<br>
<form>
Background color: <input name=bgcolor value="#ffffff">
<input type=submit value="Set color">
</form>

<div id="viewsource"><a href="index-source.html">View sourcecode</a></div>
</div>
</body>
</html>
```
# Password for the next level
EAGkE8uzFTxeoTT2mMst9Xy7PX6guEng
