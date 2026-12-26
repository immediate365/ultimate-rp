<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/monitor.php';
require 'includes/SampRconAPI.php';

if (!($player->LoggedIn())) {
  header('Location: login.php');
  die();
}
$monitor = new SACNR\Monitor;
$players = $monitor->get_players_by_ip("127.0.0.1", "7777");
require 'includes/header.php';
if (!($player->isAdmin($connect))) {
  die('You are not admin, IP Has been logged for Security Purposes ' . $_SERVER['REMOTE_ADDR'] . '');
}

if (!($player -> isAdminGreaterThan($connect, 8)))
{
  die('You are not a high enough admin, IP Has been logged for Security Purposes '.$_SERVER['REMOTE_ADDR'].'');
}
exec("ps -A | grep -i 'samp03svr' | grep -v grep", $pids);

if(isset($_POST['resetserver']))
{
	foreach ($pids as $val)
	{
		exec("kill -9 {$val}");
	}
	header('Location: server.php');
}

?>


<div class="content-wrapper">
  <!-- Content Header (Page header) -->
  <section class="content-header sty-one">
    <h1>Admin Bulletin Board</h1>
    <ol class="breadcrumb">
      <li><a href="#">Home</a></li>
      <li><i class="fa fa-angle-right"></i> Bulletin Board</li>
    </ol>
  </section>

  <!-- Main content -->
  <section class="content">
    <div class="card m-t-3">
      <div class="card-body">
        <h4 class="text-black">Server Status</h4>
        <p>as of <?php print_r(date("h:i:sa")); ?><br>
          <?php
          if (empty($pids)) {
            echo "<span style='color:red'>Server not running!</span><br>";
          } else {
            echo "<span style='color:green'>Server OK</span><br>";
          }
	   print_r($pids);
          ?>
 	<form action="server.php.php" method="post">
          <div class="col-xs-4 m-t-1">
            <button type="submit" name='resetserver' value="true" class="btn btn-danger btn-block btn-flat" style="width:20%">Force Stop Server</button>
          </div>
      	</form>
        </p>
        <div class="table-responsive">
          <div class="table-responsive">
          </div>
        </div>
      </div>

  </section>
  <!-- /.content -->
  <?php
  include 'includes/footer.php';
  ?>