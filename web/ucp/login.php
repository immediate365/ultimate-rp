<script src="https://www.google.com/recaptcha/api.js?render=REDACTED"></script>

<?php
if ( isset( $_SERVER['HTTP_X_FORWARDED_FOR'] ) ) {
	$http_x_headers = explode( ',', $_SERVER['HTTP_X_FORWARDED_FOR'] );

	$_SERVER['REMOTE_ADDR'] = $http_x_headers[0];
}

require 'includes/db.php';
require 'includes/init.php';

if ($player->LoggedIn()) {
  $errMsg = "Logging in.";
  header('Location: index.php');
  exit();
}

// Check if form was submitted:
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['recaptcha_response'])) {

    // Build POST request:
    $recaptcha_url = 'https://www.google.com/recaptcha/api/siteverify';
    $recaptcha_secret = 'REDACTED';
    $recaptcha_response = $_POST['recaptcha_response'];

    // Make and decode POST request:
    $recaptcha = file_get_contents($recaptcha_url . '?secret=' . $recaptcha_secret . '&response=' . $recaptcha_response);
    $recaptcha = json_decode($recaptcha);
    // Take action based on the score returned:
    if ($recaptcha->score >= 0.5) {
        $errMsg = "Captcha Verified.";
    } else {
          $errMsg = 'reCAPTCHA failed. Try again.';
          goto tooManyLogins;

    }

} 


if (isset($_POST['login'])) {
  $errMsg = '';
  // Get data from FORM
  $username = $_POST['username'];
  $password = $_POST['password'];
  if ($username == '')
    $errMsg = 'You did not specify a username.';
  if ($password == '')
    $errMsg = 'You did not specify a password.';
  if ($errMsg == '') {
    try {
      $stmt = $connect->prepare('SELECT count(ip) AS loginAttempts FROM attemptlog WHERE ip = :ip AND date > NOW() - INTERVAL 30 MINUTE');
      $stmt->execute(array(
        ':ip' => $_SERVER['REMOTE_ADDR']
      ));
      $data = $stmt->fetch(PDO::FETCH_ASSOC);
      if($data['loginAttempts'] > 3)
      {
          $errMsg = 'Too many recent logins. Please wait 30 minutes and try again.';
          goto tooManyLogins;
      }

      $stmt = $connect->prepare('SELECT uid, username, level FROM users WHERE username = :username AND password = :password LIMIT 1');
      $stmt->execute(array(
        ':username' => $username,
        ':password' => hash('whirlpool', $password)
      ));
      $data = $stmt->fetch(PDO::FETCH_ASSOC);

      if ($data == false) {
        $errMsg = "The username or password specified is incorrect";
        $stmt = $connect->prepare('INSERT INTO attemptlog (id, ip, date) VALUES (null, :ip, now())');
        $stmt->execute(array(
          ':ip' => $_SERVER['REMOTE_ADDR']
        ));

      } else {

        $_SESSION['key'] = hash('whirlpool', $password);
        $_SESSION['ID'] = $data['uid'];
        $_SESSION['username'] = $data['username'];
        $_SESSION['level'] = $data['level'];
        $_SESSION['authorized'] = 0;
        header('Location: index.php');
        exit();
      }
      tooManyLogins:
    } catch (PDOException $e) {
      $errMsg = $e->getMessage();
    }
  }
}

?>

<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>Ultimate Roleplay - Login</title>
  <!-- Tell the browser to be responsive to screen width -->
  <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">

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
<style>
  [data-slides] {
    background: url(./dist/bg/2.jpg);
    background-size: cover;
    background-repeat: no-repeat;
    background-position: center top;
    background-size: cover;
    transition: background-image 1s linear;
  }
</style>

<body class="hold-transition login-page sty1" data-slides='[
    "./dist/bg/1.jpg?2",
    "./dist/bg/2.jpg?2",
    "./dist/bg/3.jpg?2",
    "./dist/bg/4.jpg?2",
    "./dist/bg/5.jpg?2",
    "./dist/bg/6.jpg?2",
    "./dist/bg/7.jpg?2",
    "./dist/bg/8.jpg?2",
    "./dist/bg/9.jpg?2"
  ]'>

  <div class="login-box sty1">
    <div class="login-box-body sty1">
      <div class="login-logo">
        <a href="index.php"><img src="dist/img/urp.png" style="max-width:100%; max-height:100%;" alt=""></a>
      </div>
      <?php
      if (isset($errMsg) && strlen($errMsg) > 2) {
        echo '<div class="alert alert-danger alert-dismissible fade show" role="alert"> <strong>Login Failed</strong><br>' . $errMsg;
        echo '<button type="button" class="close" data-dismiss="alert" aria-label="Close"> <span aria-hidden="true">×</span> </button></div>';
      }
      ?>
      <p class="login-box-msg" style="padding-bottom: 10px; color: white;"> Sign in to start your session </p>
      <form action="login.php" method="post">
        <div class="form-group has-feedback">
          <input type="text" name="username" value="<?php if (isset($_POST['username'])) echo $_POST['username'] ?>" class="form-control sty1" autocomplete="off" placeholder="Username">
        </div>
        <div class="form-group has-feedback">
          <input type="password" name="password" value="<?php if (isset($_POST['password'])) echo $_POST['password'] ?>" class="form-control sty1" autocomplete="off" placeholder="Password">
        </div>
        <div>
          <div class="col-xs-8">
            <div class="checkbox icheck">
              <label>
                <input type="checkbox">
                Remember Me </label>
              <a href="#" class="pull-right" data-toggle="modal" data-target="#passwordModal"><i class="fa fa-lock"></i> Forgot password?</a> </div>
          </div>
          <!-- /.col -->
          <div class="col-xs-4 m-t-1">
	    <input type="hidden" name="recaptcha_response" id="recaptchaResponse">
            <button type="submit" name='login' value="Login" class="btn btn-primary btn-block btn-flat">Sign In</button>
          </div>
          <!-- /.col -->
        </div>
      </form>
    </div>
    <!-- /.login-box-body -->
  </div>
  <!-- /.login-box -->

  <!-- Modal -->
  <div class="modal fade" id="passwordModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="exampleModalLabel" style="color: black;">Forgot your password?</h5>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body">
          If you have forgotten your password or username, the best way to recover this would be through our <a href="https://forum.theultimateroleplay.com/">official website</a> you can post an administrative request <a href="https://forum.theultimateroleplay.com/index.php?forums/administrative-requests.5/post-thread">HERE</a>, make sure you fill out all the required information.
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>

  <!-- jQuery 3 -->
  <script src="dist/js/jquery.min.js"></script>

  <!-- v4.0.0-alpha.6 -->
  <script src="dist/bootstrap/js/bootstrap.min.js"></script>

  <!-- template -->
</body>

</html>

<script>
  ! function(t) {
    "use strict";
    var a = t("[data-slides]"),
      s = a.data("slides"),
      e = s.length,
      n = function() {
        a.css("background-image", 'url("' + s[Math.floor(Math.random() * e)] + '")').show(0, function() {
          setTimeout(n, 5e3)
        })
      };
    n()
  }(jQuery);
</script>
    <script>
        grecaptcha.ready(function () {
            grecaptcha.execute('REDACTED', { action: 'contact' }).then(function (token) {
                var recaptchaResponse = document.getElementById('recaptchaResponse');
                recaptchaResponse.value = token;
            });
        });
    </script>
