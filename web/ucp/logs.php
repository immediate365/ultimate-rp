<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if(!($player -> LoggedIn()))
{
	header('Location: login.php');
	die();
}

if (!($player -> isAdmin($connect)))
{
  die('You are not admin, IP Has been logged for Security Purposes '.$_SERVER['REMOTE_ADDR'].'');
}
/*if(!($player -> logAccess($connect)))
{
	die('You do not have access to view logs.');
}*/
if(isset($_GET['log']))
{
	if($_GET['log'] >= 0 || $_GET['log'] <= 19)
	{
		switch($_GET['log'])
		{
		    case 0: $logType = "log_admin"; break;
		    case 1: $logType = "log_bans"; break;
		    case 2: $logType = "log_cheat"; break;
		    case 3: $logType = "log_contracts"; break;
		    case 4: $logType = "log_dicebet"; break;
		    case 5: $logType = "log_faction"; break;
		    case 6: $logType = "log_gang"; break;
		    case 7: $logType = "log_give"; break;
		    case 8: $logType = "log_givecookie"; break;
		    case 9: $logType = "log_givegun"; break;
		    case 10: $logType = "log_givemoney"; break;
		    case 11: $logType = "log_makeadmin"; break;
		    case 12: $logType = "log_makehelper"; break;
		    case 13: $logType = "log_namechanges"; break;
		    case 14: $logType = "log_namehistory"; break;
		    case 15: $logType = "log_property"; break;
		    case 16: $logType = "log_punishments"; break;
		    case 17: $logType = "log_referrals"; break;
		    case 18: $logType = "log_setstat"; break;
		    case 19: $logType = "log_vip"; break;
		    case 20: $logType = "log_dynamic"; break;
		    case 21: $logType = "log_usecookie"; break;
		}
		if($logType == "log_namehistory")
		{
			header('Location: namehistory.php');
			return;
		}

    		if(isset($_GET['search']))
  		{
	   		$result = $connect -> prepare("SELECT * FROM `{$logType}` WHERE description LIKE ? ORDER BY `date` DESC");
   			$result -> execute(array("%{$_GET['search']}%"));	
		}
		else
		{
    			$result = $connect ->query("SELECT * FROM `{$logType}` ORDER BY `date` DESC");
		}

		$resultTotal = $connect->query("SELECT COUNT(*) FROM `{$logType}`")->fetchColumn();
		$resultThisWeek = $connect->query("SELECT COUNT(*) FROM `{$logType}` WHERE date >= DATE(NOW()) - INTERVAL 1 WEEK")->fetchColumn();
		$resultThisMonth = $connect->query("SELECT COUNT(*) FROM `{$logType}` WHERE date >= DATE(NOW()) - INTERVAL 1 MONTH")->fetchColumn();
		$resultThisYear = $connect->query("SELECT COUNT(*) FROM `{$logType}` WHERE date >= DATE(NOW()) - INTERVAL 1 YEAR")->fetchColumn();
	}
	else
	{
	    die('Log type does not exist.');
	}

	if(($_GET['log'] == 11 || $_GET['log'] == 20) && !($player -> isAdminGreaterThan($connect, 6)))
	{
	   die('You are not authorized to view this log');
	}
}
else
{
	die('No log type specified');
}

?>
<!-- Main content -->
<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <section class="content-header sty-one">
      <h1>The Ultimate Log Viewer</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
	<li><i class="fa fa-angle-right"></i> <a href="thelogs.php">Log list<a/> </li>
        <li><i class="fa fa-angle-right"></i> Log viewer</li>
      </ol>
    </section>
    
    <!-- Main content -->
	<div class="content"> 
      <!-- Small boxes (Stat box) -->
      <div class="row">
        <div class="col-lg-12">
          <div class="card">
          <div class="card-body">
            <div class="row">
              <div class="col-lg-12">
                <h4 class="text-black m-b-1">Viewing internal '<?php echo $logType; ?>'</h4>
                <p style="color: red;">Any information found on the administrative side of the UCP may NOT be shared with other players without consulting Server Management.</p>
                <div class="row m-t-4">
                  <div class="col-lg-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-darkblue">
                    <div class="col-12">
                    <span class="info-box-icon bg-transparent"><i class="ti-stats-up text-white"></i></span>
                      <div class="info-box-content">
                        <h6 class="info-box-text text-white">Total Count</h6>
                        <h1 class="text-white"><?php echo number_format($resultTotal); ?></h1>
                        <span class="progress-description text-white">Incredible. </span> </div>
                      </div> 
                    </div>
                    <!-- /.info-box --> 
                  </div>
                  <!-- /.col -->
                  <div class="col-lg-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-green text-white">
                    <div class="col-12">
                    <span class="info-box-icon bg-transparent"><i class="ti-face-smile"></i></span>
                      <div class="info-box-content">
                        <h6 class="info-box-text text-white">This Week</h6>
                        <h1 class="text-white"><?php echo number_format($resultThisWeek); ?></h1>
                        <span class="progress-description text-white">Not bad. </span> </div>
                      </div>
                    </div>
                    <!-- /.info-box --> 
                  </div>
                  <!-- /.col -->
                  <div class="col-lg-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-aqua">
                    <div class="col-12">
                    <span class="info-box-icon bg-transparent"><i class="ti-bar-chart"></i></span>
                      <div class="info-box-content">
                        <h6 class="info-box-text text-white">This Month</h6>
                        <h1 class="text-white"><?php echo number_format($resultThisMonth); ?></h1>
                        <span class="progress-description text-white">Quite impressive. </span> </div>
                      </div>
                    </div>
                    <!-- /.info-box --> 
                  </div>
                  <!-- /.col -->
                  <div class="col-lg-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-orange">
                    <div class="col-12">
                    <span class="info-box-icon bg-transparent"><i class="ti-angle-double-up"></i></span>
                      <div class="info-box-content">
                        <h6 class="info-box-text text-white">This Year</h6>
                        <h1 class="text-white"><?php echo number_format($resultThisYear); ?></h1>
                        <span class="progress-description text-white">Just wow.</span> </div>
                      </div>
                    </div>
                    <!-- /.info-box --> 
                  </div>
                  <!-- /.col --> 
                </div>
                <div class="box-body">
                <div class="table-responsive">
                <table id="example1" class="table table-bordered table-striped">
                <thead>
                <tr>
                  <th>ID #</th>
                  <th>Date</th>
                  <th>Description</th>
                </tr>
                </thead>
                <tbody>
                <?php
                    while($row = $result -> fetch()) {
                      echo "<tr>";
                      echo "<td>". $row['id'] ."</td>";
                      echo "<td>". $row['date'] ."</td>";
                      echo "<td>". $row['description'] ."</td>";
                      echo "</tr>";
                    }
                ?>


                </tbody>
                <tfoot>
                <tr>
                  <th>ID #</th>
                  <th>Date</th>
                  <th>Description</th>
                </tr>
                </tfoot>
              </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
          </div>
        </div>
      </div>
      <!-- Main row --> 
    </div>
    <!-- /.content --> 
<?php
include 'includes/footer.php';
?>
<script src="dist/plugins/datatables/jquery.dataTables.min.js"></script> 
<script src="dist/plugins/datatables/dataTables.bootstrap.min.js"></script> 
<script>
  $(function () {
    $('#example1').DataTable()
  })
</script>