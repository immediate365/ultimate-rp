<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if(!($player -> LoggedIn()))
{
	header('Location: login.php');
	die();
}
require_once("includes/monitor.php");
$monitor = new SACNR\Monitor;
$serverInfo = $monitor->get_info_by_ip("127.0.0.1", 7777);


require './vendor/autoload.php';

use Phpfastcache\Helper\Psr16Adapter;
use Phpfastcache\CacheManager;
$defaultDriver = 'Sqlite';

$Psr16Adapter = new Psr16Adapter($defaultDriver);

if(!$Psr16Adapter->has('datacache')){
    // Setter action
  $cachedData = array(
    'active' => $connect->query('SELECT COUNT(*) FROM users WHERE lastlogin >= DATE(NOW()) - INTERVAL 1 WEEK')->fetchColumn(),
    'total' => $connect->query('SELECT COUNT(*) FROM users')->fetchColumn(),
    'newreg' => $connect->query('SELECT COUNT(*) FROM users WHERE regdate >= DATE(NOW()) - INTERVAL 1 WEEK')->fetchColumn(),
    'economy' => $connect->query('SELECT sum(cash) + sum(bank) FROM users')->fetchColumn(),
    'economy_prop_biz' => $connect->query('SELECT sum(cash) FROM businesses')->fetchColumn(),
    'economy_prop_house' => $connect->query('SELECT sum(cash) FROM houses')->fetchColumn(),
    'staffcount' => $connect->query('SELECT COUNT(*) FROM users WHERE adminlevel > 0 OR moderator > 0 OR helperlevel > 0')->fetchColumn(),
    'bizcount' => $connect->query('SELECT COUNT(*) FROM businesses')->fetchColumn(),
    'housecount' => $connect->query('SELECT COUNT(*) FROM houses')->fetchColumn(),
    'entcount' => $connect->query('SELECT COUNT(*) FROM entrances')->fetchColumn(),
    'landcount' => $connect->query('SELECT COUNT(*) FROM lands')->fetchColumn()
  );
  $Psr16Adapter->set('datacache', $cachedData, 300);// 5 minutes
}else{
    // Getter action
    $cachedData = $Psr16Adapter->get('datacache');
}

$recentBans = $connect->prepare('SELECT * FROM bans ORDER BY date DESC LIMIT 5');
$recentBans -> execute();

$stmt = $connect->prepare('SELECT exp, hours, adminlevel, helperlevel, moderator, vippackage, lastlogin FROM users WHERE uid = :uid');
$stmt->execute(array(
  ':uid' => $_SESSION['ID']
  ));
$playerData = $stmt->fetch(PDO::FETCH_ASSOC);

$stmt = $connect->prepare('SELECT COUNT(*) FROM users WHERE lastlogin >= DATE(NOW()) - INTERVAL 1 WEEK AND uid = :uid');
$stmt->execute( array(':uid' => $_SESSION['ID']));
$activity = $stmt->fetchColumn();
?>
<!-- Chartist CSS -->
<link rel="stylesheet" href="dist/plugins/chartist-js/chartist.min.css">
<link rel="stylesheet" href="dist/plugins/chartist-js/chartist-plugin-tooltip.css">
  <!-- Content Wrapper. Contains page content -->
<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="box box-widget widget-user">
            <div class="widget-user-header bg-black" style="background: url('dist/img/user-bg.jpg');">
              <h3 class="widget-user-username"><?php echo $player -> formatName($_SESSION['username']);?></h3>
                <h5 class="widget-user-desc">
                <?php
                  if(isset($playerData) && ($playerData['adminlevel'] > 0 || $playerData['helperlevel'] > 0 || $playerData['moderator'] > 0))
                    echo 'Staff Member';
                  else if($playerData['vippackage'] > 0)
                    echo 'VIP Player';
                  else if($playerData['hours'] > 250)
                    echo 'Dedicated Player';
                  else
                    echo 'Player';
                ?>
                </h5>
            </div>
            <div class="widget-user-image"> <img class="img-circle" src="../images/100skin/<?php echo $hData['skin'];?>.png" alt="User Avatar"> </div>
            <div class="box-footer">
              <div class="text-center">
                <p>                    You have been marked as <?php echo ($activity == 1) ? ("<i style='color: green;'>active</i>") : ("<i style='color: red;'>inactive</i>"); ?> for this week.<br> Registered on <?php echo $hData['regdate']; ?> <br> Last Login on <?php echo $playerData['lastlogin']; ?></p>
              </div>
              <div class="row">
                <div class="col-sm-4 border-right">
                  <div class="description-block">
                    <h5 class="description-header"><?php echo $playerData['hours']; ?></h5>
                    <span class="description-text">HOURS</span> </div>
                </div>
                <div class="col-sm-4 border-right">
                  <div class="description-block">
                    <h5 class="description-header"><?php echo $hData['level']; ?></h5>
                    <span class="description-text">LEVEL</span> </div>
                </div>
                <div class="col-sm-4">
                  <div class="description-block">
                    <h5 class="description-header"><?php echo $playerData['exp']; ?></h5>
                    <span class="description-text">EXPERIENCE</span> </div>
                </div>
              </div>
            </div>
          </div>
    <section class="content-header sty-one">
      <h1>Dashboard</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Dashboard</li>
      </ol>
    </section>
    
    <!-- Main content -->
    <section class="content">
      <div class="alert alert-dark" role="alert">UCP v2.0 is still underconstruction and may not be fully functional.</div>
      <div class="row">
        <div class="col-lg-3 col-sm-6 col-xs-12 m-b-3">
          <div class="card">
            <div class="card-body box-rounded box-gradient"> <span class="info-box-icon bg-transparent"><i class="ti-stats-up text-white"></i></span>
              <div class="info-box-content">
                <h6 class="info-box-text text-white">Server Rank</h6>
                <h1 class="text-white"><?php echo '282'; ?></h1>
                <span class="progress-description text-white">  SACNR Monitor</span> </div>
            </div>
          </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-xs-12 m-b-3">
          <div class="card">
            <div class="card-body box-rounded box-gradient-4"> <span class="info-box-icon bg-transparent"><i class="ti-face-smile text-white"></i></span>
              <div class="info-box-content">
                <h6 class="info-box-text text-white">Total Registrations</h6>
                <h1 class="text-white"><?php echo number_format($cachedData['total']); ?></h1>
                <span class="progress-description text-white"> to date</span> </div>
            </div>
          </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-xs-12 m-b-3">
          <div class="card">
            <div class="card-body box-rounded box-gradient-2"> <span class="info-box-icon bg-transparent"><i class="ti-bar-chart text-white"></i></span>
              <div class="info-box-content">
                <h6 class="info-box-text text-white">Active Players</h6>
                <h1 class="text-white"><?php echo number_format($cachedData['active']); ?></h1>
                <span class="progress-description text-white">  this week</span> </div>
            </div>
          </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-xs-12 m-b-3">
          <div class="card">
            <div class="card-body box-rounded box-gradient-3"> <span class="info-box-icon bg-transparent"><i class=" ti-user text-white"></i></span>
              <div class="info-box-content">
                <h6 class="info-box-text text-white">New Users</h6>
                <h1 class="text-white"> <?php echo number_format($cachedData['newreg']); ?></h1>
                <span class="progress-description text-white"> this week</span> </div>
            </div>
          </div>
        </div>
      </div>
      <!-- /.row -->
     <div class="row">
        <div class="col-lg-3 col-xs-6 m-b-3">
          <div class="card">
            <div class="card-body"><span class="info-box-icon bg-aqua"><i class="icon-briefcase"></i></span>
              <div class="info-box-content"> <span class="info-box-number"><?php echo number_format($cachedData['bizcount']); ?></span> <span class="info-box-text">Businesses</span> </div>
            </div>
          </div>
        </div>
        <div class="col-lg-3 col-xs-6 m-b-3">
          <div class="card">
            <div class="card-body"><span class="info-box-icon bg-green"><i class="icon-home"></i></span>
              <div class="info-box-content"> <span class="info-box-number"><?php echo number_format($cachedData['housecount']); ?></span> <span class="info-box-text">Houses</span></div>
            </div>
          </div>
        </div>
        <div class="col-lg-3 col-xs-6 m-b-3">
          <div class="card">
            <div class="card-body"><span class="info-box-icon bg-yellow"><i class="icon-login"></i></span>
              <div class="info-box-content"> <span class="info-box-number"><?php echo number_format($cachedData['entcount']); ?></span> <span class="info-box-text">Entrances</span></div>
            </div>
          </div>
        </div>
        <div class="col-lg-3 col-xs-6 m-b-3">
          <div class="card">
            <div class="card-body"><span class="info-box-icon bg-red"><i class="icon-layers"></i></span>
              <div class="info-box-content"> <span class="info-box-number"><?php echo number_format($cachedData['landcount']); ?></span> <span class="info-box-text">Lands</span></div>
            </div>
          </div>
        </div>
      </div>
      
      <div class="row">
        <div class="col-xl-8">
          <div class="info-box">
            <div class="card-header">
              <h5 class="card-title">Recent Bans <a class="btn btn-sm btn-primary pull-right text-white">View all</a></h5>
            </div>
            <div class="table-responsive">
              <table class="table table-hover">
                <thead>
                  <tr>
                    <th>Username</th>
                    <th>Date</th>
                    <th>Type</th>
                    <th>Admin</th>
                    <th>Reason</th>
                  </tr>
                </thead>
                <tbody>
		<?php
		while($row = $recentBans -> fetch()) {
                  	echo "<tr>
                    	<td>". $player -> formatName($row['username']) ."</td>
                    	<td>". $row['date'] ."</td>";
                    	
			if($row['permanent'] == 1)
			  echo "<td><button type='button' class='btn btn-sm btn-outline-danger btn-rounded'>Permanent</button></td>";
			else if(strpos($row['ip'], '*.*') != false)
			  echo "<td><button type='button' class='btn btn-sm btn-outline-warning btn-rounded'>Range-banned</button></td>";
			else
			  echo "<td><button type='button' class='btn btn-sm btn-outline-secondary btn-rounded'>Banned</button></td>";
			
			echo "<td>". $player -> formatName($row['bannedby']) ."</td>
                    	<td>". $row['reason'] ."</td>
                 	</tr>";
		}
		?>
                </tbody>
              </table>
            </div>
          </div>
        </div>
        <div class="col-xl-4 m-b-3">
          <div class="box-gradient">
            <div class="card-body text-white">
              <h5>Economy</h5>
              <?php $economy = $cachedData['economy'] + $cachedData['economy_prop_biz'] + $cachedData['economy_prop_house']; ?>
              <h1>$ <?php echo number_format($economy); ?></h1>
              <h5></h5>
              <div class="m-t-5 m-b-3"><span class="line">2,8,6,5,12,24,10,9,32,36</span></div>
              <p>Spread across all accounts present in the server.</p>
            </div>
          </div>
        </div>
      </div>
      <!-- /.row -->
      
      <div class="row">
        <div class="col-lg-4">
          <div class="box box-widget widget-user-2 m-t-3 m-b-3">
            <div class="widget-user-header bg-yellow">
              <div class="widget-user-image"> </div>
              <h3 class="widget-user-username">Forum Links</h3>
              <h5 class="widget-user-desc"></h5>
            </div>
            <div class="box-footer no-padding">
              <ul class="nav nav-stacked">
                <li><a href="https://forum.theultimateroleplay.com/index.php?forums/announcements-news.2/">Announcements <span class="pull-right badge bg-blue">1</span></a></li>
                <li><a href="https://forum.theultimateroleplay.com/index.php?pages/Rules/">Server Rules <span class="pull-right badge bg-aqua">2</span></a></li>
                <li><a href="https://forum.theultimateroleplay.com/index.php?threads/ultimate-roleplay-server-information.1/">Server Information<span class="pull-right badge bg-green">3</span></a></li>
                <li><a href="https://forum.theultimateroleplay.com/index.php?threads/ultimate-roleplay-administrative-roster.4/">Administrative Roster <span class="pull-right badge bg-red">4</span></a></li>
                <li><a href="https://ucp.theultimateroleplay.com/home.php">Frequently Asked Questions <span class="pull-right badge bg-purple">5</span></a></li>
              </ul>
            </div>
          </div>
        </div>
        <div class="col-lg-8">
          <div class="info-box">
            <div class="card tab-style1"> 
              <!-- Nav tabs -->
              <ul class="nav nav-tabs profile-tab" role="tablist">
                <li class="nav-item"> <a class="nav-link active" data-toggle="tab" href="#home" role="tab" aria-expanded="true">Server Information</a> </li>
                <li class="nav-item"> <a class="nav-link" data-toggle="tab" href="#profile" role="tab" aria-expanded="false">Teamspeak</a> </li>
                <li class="nav-item"> <a class="nav-link" data-toggle="tab" href="#settings" role="tab">Discord</a> </li>
              </ul>
              <!-- Tab panes -->
              <div class="tab-content">
                <div class="tab-pane active" id="home" role="tabpanel" aria-expanded="true">
                  <div class="card-body">
			<a href="http://www.game-state.com/127.0.0.1:7777/"><img src="https://www.game-state.com/127.0.0.1:7777/560x95_FFFFFF_FF9900_000000_000000.png" alt="www.Game-State.com" style="border-style: none;" /></a>
		</div>
                </div>
                <!--second tab-->
                <div class="tab-pane" id="profile" role="tabpanel" aria-expanded="false">
                  <div class="card-body">
		<div class="col" style="padding 20px;">
			<span id="its287758">
			<a href="https://www.teamspeak3.com/">teamspeak</a> Hosting by TeamSpeak3.com</span>
			<script type="text/javascript" src="https://view.light-speed.com/teamspeak3.php?IP=ts.theultimateroleplay.com&PORT=9987&QUERY=10011&UID=287758&display=block&font=11px&background=transparent&server_info_background=transparent&server_info_text=%23ffffff&server_name_background=transparent&server_name_text=%23ffffff&info_background=transparent&channel_background=transparent&channel_text=%23ffffff&username_background=transparent&username_text=%23ffffff"></script>
	            </div>       
        	        </div>
                </div>
                <div class="tab-pane" id="settings" role="tabpanel">
		<div class="col" style="padding: 10px;"><iframe src="https://discordapp.com/widget?id=627056025987710997&theme=dark" height="500" width="100%" allowtransparency="true" frameborder="0"></iframe></div>
                  <div class="card-body">
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- /.row --> 
      
      <!-- /.row --> 
    </section>
    <!-- /.content --> 
<?php
include 'includes/footer.php';
?>