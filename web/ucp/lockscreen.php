
<?php
require 'includes/db.php';
require 'includes/init.php';

$stmt = $connect->prepare('SELECT skin, adminlevel FROM users WHERE uid = :uid');
$stmt->execute(array(
  ':uid' => $_SESSION['ID']
));
$hData = $stmt->fetch(PDO::FETCH_ASSOC);

if($_SESSION['authorized'] == true)
{
	header('Location: admin.php');
        exit();
}

if(isset($_POST['verify']))
{
   $errMsg = '';
   $key = $_SESSION['key'];
   $password = hash('whirlpool', $_POST['password']);
   if($password == '')
      $errMsg = 'You did not specify a password.';
   
   if($hData['adminlevel'] < 1)
   {
 	$errMsg = 'User account does not have administrative priviledges.';
   }
   else if(hash_equals($key, $password))
   {
	header('Location: admin.php');
	$_SESSION['authorized'] = true;
        exit();
   }
   else
   {
	$errMsg = 'Unable to verify password.';
   }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<title>Ultimate Roleplay | Authorization</title>
<!-- Tell the browser to be responsive to screen width -->
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- v4.0.0-alpha.6 -->
<link rel="stylesheet" href="dist/bootstrap/css/bootstrap.min.css">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700" rel="stylesheet">

<!-- Theme style -->
<link rel="stylesheet" href="dist/css/style.css">
<link rel="stylesheet" href="dist/css/font-awesome/css/font-awesome.min.css">
<link rel="stylesheet" href="dist/css/et-line-font/et-line-font.css">
<link rel="stylesheet" href="dist/css/themify-icons/themify-icons.css">

<!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
<!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
<!--[if lt IE 9]>
  <script src="https://oss.maxcdn.com/html5shiv/3.7.3/html5shiv.min.js"></script>
  <script src="https://oss.maxcdn.com/respond/1.4.2/respond.min.js"></script>
<![endif]-->

</head>
<body class="hold-transition lockscreen">
<!-- Automatic element centering -->
   <?php
      if(isset($errMsg) && strlen($errMsg) > 2)
      {
        echo '<div class="alert alert-danger alert-dismissible fade show" role="alert"> <strong>Login Failed</strong><br>'.$errMsg;
        echo '<button type="button" class="close" data-dismiss="alert" aria-label="Close"> <span aria-hidden="true">×</span> </button></div>';
      }
    ?>
<div class="lockscreen-wrapper">
  <div class="lockscreen-logo">
    <a href="index.html"><img src="dist/img/logo.png" alt="" style="width: 100%; height: auto;"></a>
  </div>
  <!-- User name -->
  <div class="lockscreen-name" style="color: black;"><?php echo $player -> formatName($_SESSION['username']); ?></div>

  <!-- START LOCK SCREEN ITEM -->
  <div class="lockscreen-item">
    <!-- lockscreen image -->
    <div class="lockscreen-image" style="background-color: gold;">
      <img src="../images/100skin/<?php echo $hData['skin'];?>.png" class="user-image" alt="User Image">
    </div>
    <!-- /.lockscreen-image -->

    <!-- lockscreen credentials (contains the form) -->
    <form class="lockscreen-credentials" action="lockscreen.php" method="post">
      <div class="input-group">
        <input type="password" name="password" class="form-control" placeholder="password">

        <div class="input-group-btn">
          <button type="submit" name='verify' value="Verify" class="btn"><i class="fa fa-arrow-right text-muted"></i></button>
        </div>
      </div>
    </form>
    <!-- /.lockscreen credentials -->

  </div>
  <!-- /.lockscreen-item -->
  <div class="help-block text-center">
    Enter your password to retrieve your session
  </div>
  <div class="text-center m-t-1">
    <a href="logout.php">Or sign in as a different user</a>
  </div>
  <div class="lockscreen-footer text-center">
    Copyright © 2019 Ultimate Roleplay. <br>All rights reserved.
  </div>
</div>
<!-- /.center -->
<!-- /.login-box --> 

<!-- jQuery 3 --> 
<script src="dist/js/jquery.min.js"></script> 

<!-- v4.0.0-alpha.6 --> 
<script src="dist/bootstrap/js/bootstrap.min.js"></script> 

<!-- template --> 
<script src="dist/js/niche.js"></script>
</body>
</html>