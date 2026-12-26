<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if(!($player -> LoggedIn()))
{
	header('Location: login.php');
	die();
}

$stmt = $connect->prepare('SELECT forumid FROM users WHERE uid = ? LIMIT 1');
$stmt->execute(array($_SESSION['ID']));
$playerData = $stmt->fetch(PDO::FETCH_ASSOC);

if($playerData['forumid'] > 0) {
    echo '<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>Verification for Forum Account Link</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Forum Login</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="row">
        <div class="col-lg-12">
          <div class="card card-outline">
            <div class="card-header bg-blue">
              <h5 class="text-white m-b-0">You already have a forum account linked.</h5>
            </div>
            <div class="card-body">
			You may navigate to somewhere else.';

    $headers = array(
        'Content-type: application/x-www-form-urlencoded',
        'XF-Api-Key: REDACTED',
    );

    $url = 'https://ultimaterp.net/forum/index.php/api/users/'.$playerData['forumid'].'?api_bypass_permissions=1';

    $ch = curl_init();
    curl_setopt_array($ch, array(
        CURLOPT_HTTPHEADER => $headers,
        CURLOPT_URL => $url,
        CURLOPT_POST => 0,
        CURLOPT_RETURNTRANSFER => true,
    ));

	$json = curl_exec($ch);
            if(isset($json))
            {
                $userData = json_decode($json);
                if(isset($userData->user->user_id))
		            {
                  echo "<hr><img src=". $userData->user->avatar_urls->o ."></img>";
                  echo "<br>Welcome Back, <B>". $userData->user->username." </B>[". $userData->user->user_title."]";
                  echo "<br>User group IDs: ". $userData->user->user_group_id .", ". implode(",", $userData->user->secondary_group_ids);
		            }
            }


		echo'<hr><a href="profile.php"><button type="button" class="btn btn-success"><i class="fa fa-magic"></i> Return to Profile</button></a>
            </div>
          </div>
        </div>
      </div>
    </div>
';
include 'includes/footer.php';
    die();
}

if(isset($_POST['submit']))
{
        //PVxkFGFDnimUAqfwLbVSRjpx1J1kPuMn, REDACTED
    $headers = array(
        'Content-type: application/x-www-form-urlencoded',
        'XF-Api-Key: REDACTED',
    );

    $url = 'https://ultimaterp.net/forum/index.php?api/users/'; //=. $_POST['Username'] .'&password='. $_POST['Password'];

    $ch = curl_init();
    //curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    //curl_setopt($ch, CURLOPT_URL, $url);
    //curl_setopt($ch, CURLOPT_POST, 1);

    curl_setopt_array($ch, array(
        CURLOPT_HTTPHEADER => $headers,
        CURLOPT_URL => $url,
        CURLOPT_POST => 1,
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POSTFIELDS => "login=".$_POST['Username']."&password=".$_POST['Password']."&limit_ip=".$_SERVER["HTTP_CF_CONNECTING_IP"]
    ));

    $json = curl_exec($ch);
}

?>

<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>Verification for Forum Account Link</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Forum Login</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="row">
        <div class="col-lg-12">
          <div class="card card-outline">
            <div class="card-header bg-blue">
              <h5 class="text-white m-b-0">Enter your forum login details below to proceed</h5>
            </div>
            <div class="card-body">
              <form method="post" action="forum.php">
              <div class="form-group">
                <label for="Username">Username</label>
                <input type="text" class="form-control" name="Username" placeholder="User">
              </div>
              <div class="form-group">
                <label for="Password">Password</label>
                <input type="password" class="form-control" name="Password" placeholder="Password">
              </div>
              <button type="submit" value="click" name="submit" class="btn btn-success">Submit</button>
            </form>
            <?php 
            if(isset($json))
            {
		            echo '<hr>';
                $userData = json_decode($json);
                if(isset($userData->user->user_group_id))
		            {
                  echo "<img src=". $userData->user->avatar_urls->o ."></img>";
                  echo "<br>Welcome Back, <B>". $userData->user->username." </B>[". $userData->user->user_title."]";
                  echo "<br>You are now verified.";
                  echo "<br>User group IDs: ". $userData->user->user_group_id .", ". implode(",", $userData->user->secondary_group_ids);
                  $stmt = $connect->prepare('UPDATE users SET forumid = ? WHERE uid = ? LIMIT 1');
                  $stmt->execute(array($userData->user->user_id, $_SESSION['ID']));

		            }
            }
            ?>
            </div>
          </div>
        </div>
      </div>
    </div>

<?php
include 'includes/footer.php';
?>
