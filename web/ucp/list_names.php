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


if(isset($_GET['search']))
{
  $result = $connect -> prepare("SELECT uid FROM `log_namehistory` WHERE newname LIKE ? OR oldname LIKE ? LIMIT 1");
  $result -> execute(array("%{$_GET['search']}%", "%{$_GET['search']}%"));	
}
else
{
  die('No name specified.');
}

$row = $result -> fetch();
if(isset($row['uid']))
{

	$stmt = $connect -> prepare("SELECT username, uid FROM users WHERE uid = ? LIMIT 1");
 	$stmt -> execute(array($row['uid']));
	$playerData = $stmt -> fetch();

	$result = $connect -> prepare("SELECT * FROM log_namehistory WHERE uid = ? ORDER BY id DESC");
 	$result -> execute(array($row['uid']));
}
else
{
	die('No user found.');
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
                     <div class="box-body">



	<div class="col-xl-3 col-lg-3 col-md-3 col-sm-6 m-b-3">
          <div class="card">
            <div class="card-body">
              <div class="m-b-1"> <i class="ti-id-badge f-30 text-yellow"></i><span class="pull-right text-muted"><?php echo $playerData['username']; ?></span> </div>
              <div class="info-widget-text row">
                <div class="col-sm-6 pull-left"><span>Unique ID:</span></div>
                <div class="col-sm-6 pull-right text-right text-blue f-25"><?php echo $playerData['uid']; ?></div>
              </div>
            </div>
          </div>
        </div>


                <div class="table-responsive">
                <table id="example1" class="table table-bordered table-striped">
                <thead>
                <tr>
		  <th>ID</th>
                  <th>Date</th>
                  <th>Old Name</th>
                  <th>New Name</th>
		  <th>Changed By</th>
                </tr>
                </thead>
                <tbody>
                <?php
                    while($row = $result -> fetch()) {
                      echo "<tr>";
		      echo "<td>". $row['id'] ."</td>";
                      echo "<td>". $row['date'] ."</td>";
                      echo "<td>". $row['oldname'] ."</td>";
                      echo "<td>". $row['newname'] ."</td>";
		      echo "<td>". $row['changedby'] ."</td>";
                      echo "</tr>";
                    }
                ?>


                </tbody>
                <tfoot>
                <tr>
  		  <th>ID</th>
                  <th>Date</th>
                  <th>Old Name</th>
                  <th>New Name</th>
		  <th>Changed By</th>
                </tr>
                </tfoot>
              </table>
                  </div>
                </div>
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