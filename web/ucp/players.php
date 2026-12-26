<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/monitor.php';
require 'includes/SampRconAPI.php';

if(!($player -> LoggedIn()))
{
	header('Location: login.php');
	die();
}
$monitor = new SACNR\Monitor;
$players = $monitor->get_players_by_ip("127.0.0.1", "7777");
require 'includes/header.php';
if (!($player -> isAdmin($connect)))
{
  die('You are not admin, IP Has been logged for Security Purposes '.$_SERVER['REMOTE_ADDR'].'');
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
      <h4 class="text-black">Currently Online players</h4>
      <p>as of <?php print_r(date("h:i:sa")); echo " THE ID: ". $_POST['playerid'] . " - please beware list does not auto-update"; ?></p>
      <div class="table-responsive">
<div class="table-responsive">
                <table id="example2" class="table table-bordered table-hover no-wrap">
                  <thead>
                    <tr>
                    <th>ID</th>
                    <th>Nickname</th>
                    <th>Level</th>
                    <th>Ping</th>
		    <th>Kick</th>
                    </tr>
                  </thead>
                  <tbody>
		<?php 
		foreach ($players as $p)
		{
			echo '<tr>';
			echo '<td>' . $p -> PlayerID . '</td>';
			echo '<td>' . $p -> Nickname . '</td>';
			echo '<td>' . $p -> Score . '</td>';
			echo '<td>' . $p -> Ping . '</td>';
 			echo '<td><form action="admin.php" method="POST"> <input name="playerid" type="hidden" value="'.$p -> PlayerID.'"/><button type="submit" class="btn btn-outline-danger"><i class="ti-close" aria-hidden="true"></i></button></form></td>';
			echo '</tr>';
		}
		?>
                  </tbody>
                  <tfoot>
                    <tr>
                    <th>ID</th>
                    <th>Nickname</th>
                    <th>Level</th>
                    <th>Ping</th>
		    <th>Kick</th>
                    </tr>
                  </tfoot>
                </table>                 
 </div>
      	</div>
	</div>

    </section>
    <!-- /.content --> 
<?php
include 'includes/footer.php';
?>
