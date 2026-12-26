<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if(!($player -> LoggedIn()))
{
	header('Location: login.php');
	die();
}

include __DIR__.'/vendor/autoload.php';
use RestCord\DiscordClient;

$stmt = $connect->prepare('SELECT discord FROM users WHERE uid = ? LIMIT 1');
$stmt->execute(array($_SESSION['ID']));
$playerData = $stmt->fetch(PDO::FETCH_ASSOC);

if($playerData['discord'] > 0) {
    echo '<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>Verification for Discord Account Link</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Discord Login</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="row">
        <div class="col-lg-12">
          <div class="card card-outline">
            <div class="card-header bg-blue">
              <h5 class="text-white m-b-0">You already have a Discord account linked.</h5>
            </div>
            <div class="card-body">
      You may navigate to somewhere else.<hr>';
      
// Discord API Stuff
$client = new DiscordClient(['token' => 'REDACTED']);
$user = $client->user->getUser(['user.id' => (int) $playerData['discord']]);

echo "<h1>Hello, {$user->username}#{$user->discriminator}.</h1><br><h2>{$user->id}</h2><br><img src='https://cdn.discordapp.com/avatars/{$user->id}/{$user->avatar}.jpg' /><br><br>AvatarId: {$user->avatar}";

// ENd


		echo '<hr>
		<a href="profile.php"><button type="button" class="btn btn-success"><i class="fa fa-magic"></i> Return to Profile</button></a>
            </div>
          </div>
        </div>
      </div>
    </div>
';
    die();
}

?>

<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>Verification for Discord Account Link</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Discord Login</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="row">
        <div class="col-lg-12">
          <div class="card card-outline">
            <div class="card-header bg-blue">
              <h5 class="text-white m-b-0">Your discord details have been verified.</h5>
            </div>
            <div class="card-body">
            <?php 
            if (isset($_GET["error"])) {
              echo json_encode(array("message" => "Authorization Error"));
            } elseif (isset($_GET["code"])) {
              $redirect_uri = "http://ucp.ultimaterp.net/ucp2/discord.php";
              $token_request = "https://discordapp.com/api/oauth2/token";

              $token = curl_init();

              curl_setopt_array($token, array(
                  CURLOPT_URL => $token_request,
                  CURLOPT_POST => 1,
                  CURLOPT_POSTFIELDS => array(
                      "grant_type" => "authorization_code",
                      "client_id" => "475108166032424961",
                      "client_secret" => "REDACTED",
                      "redirect_uri" => $redirect_uri,
                      "code" => $_GET["code"]
                  )
              ));
              curl_setopt($token, CURLOPT_RETURNTRANSFER, true);

              $resp = json_decode(curl_exec($token));
              curl_close($token);

              if (isset($resp->access_token)) {
                  $access_token = $resp->access_token;

                  $info_request = "https://discordapp.com/api/users/@me";

                  $info = curl_init();
                  curl_setopt_array($info, array(
                      CURLOPT_URL => $info_request,
                      CURLOPT_HTTPHEADER => array(
                          "Authorization: Bearer {$access_token}"
                      ),
                      CURLOPT_RETURNTRANSFER => true
                  ));

                  $user = json_decode(curl_exec($info));
                  curl_close($info);

                  echo "<h1>Hello, {$user->username}#{$user->discriminator}.</h1><br><h2>{$user->id}</h2><br><img src='https://cdn.discordapp.com/avatars/{$user->id}/{$user->avatar}.jpg' /><br><br>Dashboard Token: {$access_token}";

              } else {
                  echo json_encode(array("message" => "Authentication Error"));
              }
            } else {
              echo json_encode(array("message" => "No Code Provided"));
            }
            $stmt = $connect->prepare('UPDATE users SET discord = ? WHERE uid = ? LIMIT 1');
            $stmt->execute(array($user->id, $_SESSION['ID']));

            ?>
	     <a href="profile.php"><button type="button" class="btn btn-success"><i class="fa fa-magic"></i> Return to Profile</button></a>
            </div>
          </div>
        </div>
      </div>
    </div>

<?php
include 'includes/footer.php';
?>
