<?php

if(isset($_POST['submit']))
{
        //PVxkFGFDnimUAqfwLbVSRjpx1J1kPuMn, REDACTED
    $headers = array(
        'Content-type: application/json',
        'XF-Api-Key: x',
    );

    $url = 'https://ultimaterp.net/forum/api/auth?login='. $_POST['Username'] .'&password='. $_POST['Password'].'&limit_ip=127.0.0.1';

    $ch = curl_init();
    //curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    //curl_setopt($ch, CURLOPT_URL, $url);
    //curl_setopt($ch, CURLOPT_POST, 1);

    curl_setopt_array($ch, array(
        CURLOPT_HTTPHEADER => $headers,
        CURLOPT_URL => $url,
        CURLOPT_POST => 1,
        CURLOPT_RETURNTRANSFER => true,
    ));

    $json = curl_exec($ch);

    echo $json;
}
?>



<form method="post" action="forumVerify.php">
    <input type="text" name="Username">
    <input type="password" name="Password">
    <input type="submit" value="click" name="submit"> 
</form>



<?php
if(isset($json))
{
    $userData = json_decode($json);
    
    echo "<img src=". $userData->user->avatar_urls->o ."></img>";
    echo "<br>Welcome Back, <B>". $userData->user->username." </B>[". $userData->user->user_title."]";
    echo "<br>You are now verified.";
    echo "<br>User group IDs: ". $userData->user->user_group_id .", ". implode(",", $userData->user->secondary_group_ids);
}
?>