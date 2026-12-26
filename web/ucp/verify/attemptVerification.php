<?php

    if (isset($_GET["error"])) {
        echo json_encode(array("message" => "Authorization Error"));
    } elseif (isset($_GET["code"])) {
        Header("Location: login.php?code={$_GET["code"]}");
    } else {
        Header("Location: https://discordapp.com/oauth2/authorize?client_id=x&response_type=code&scope=identify");
        //echo json_encode(array("message" => "No Code Provided"));
    }

?>