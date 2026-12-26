<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if(!($player -> LoggedIn()))
{
	header('Location: login.php');
	die();
}

$stmt = $connect->prepare('SELECT cash, bank, age, gender, phone, exp, upgradepoints FROM users WHERE uid = :uid');
$stmt->execute(array(
  ':uid' => $_SESSION['ID']
));
$playerData = $stmt->fetch(PDO::FETCH_ASSOC);

?>
<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <section class="content-header sty-one">
      <h1>Stats</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Stats</li>
      </ol>
    </section>
    
    <!-- Main content -->
    <div class="content">
	<div class="row">
        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-user f-30 text-blue"></i> <span class="pull-right text-muted">Level</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>User</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25"><?php echo number_format($hData['level']); ?></div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-id-badge f-30 text-yellow"></i> <span class="pull-right text-muted">Gender</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>Character</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25"><?php echo $playerData['gender']; ?></div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-id-badge f-30 text-yellow"></i> <span class="pull-right text-muted">Age</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>Character</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25"><?php echo number_format($playerData['age']); ?></div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-money f-30 text-green"></i> <span class="pull-right text-muted">Cash</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>Money</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25">$<?php echo number_format($playerData['cash']); ?></div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-money f-30 text-green"></i> <span class="pull-right text-muted">Bank Account</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>Money</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25">$<?php echo number_format($playerData['bank']); ?></div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-money f-30 text-green"></i> <span class="pull-right text-muted">Total Wealth</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>Money</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25">$<?php echo number_format($playerData['cash'] + $playerData['bank']); ?></div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-id-badge f-30 text-yellow"></i> <span class="pull-right text-muted">Phone Number</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>Character</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25"><?php echo $playerData['phone']; ?></div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-user f-30 text-blue"></i> <span class="pull-right text-muted">Experience Points</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>User</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25"><?php echo $playerData['exp'] . " / " . $hData['level']*4; ?></div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-money f-30 text-green"></i> <span class="pull-right text-muted">Next Level Cost</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>Money</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25">$<?php echo number_format($hData['level']*5000); ?></div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-user f-30 text-blue"></i> <span class="pull-right text-muted">Upgrade Points</span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>User</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25"><?php echo number_format($playerData['upgradepoints']); ?></div>
              </div>
            </div>
          </div>
        </div>

	</div>
    </div>
    <!-- /.content --> 
<?php
include 'includes/footer.php';
?>