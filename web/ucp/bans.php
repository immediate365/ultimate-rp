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

$recentBans = $connect->prepare('SELECT * FROM bans ORDER BY date');
$recentBans -> execute();
?>
<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <section class="content-header sty-one">
      <h1>Ban List</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Ban List</li>
      </ol>
    </section>
    
    <!-- Main content -->
    <section class="content">
	<div class="card m-t-3">
      <div class="card-body">
      <h4 class="text-black">Currently Banned players</h4>
      <p>as of <?php print_r(date("h:i:sa"));?></p>
      <div class="table-responsive">
       <table id="example1" class="table table-bordered table-striped">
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
                    	<td>". $row['username'] ."</td>
                    	<td>". $row['date'] ."</td>";
                    	
			if($row['permanent'] == 1)
			  echo "<td><button type='button' class='btn btn-sm btn-outline-danger btn-rounded'>Permanent</button></td>";
			else if(strpos($row['ip'], '*.*') != false)
			  echo "<td><button type='button' class='btn btn-sm btn-outline-warning btn-rounded'>Range-banned</button></td>";
			else
			  echo "<td><button type='button' class='btn btn-sm btn-outline-secondary btn-rounded'>Banned</button></td>";
			
			echo "<td>". $row['bannedby'] ."</td>
                    	<td>". $row['reason'] ."</td>
                 	</tr>";
		}
		?>
                </tbody>
		<tfoot>
                <tr>
                    <th>Username</th>
                    <th>Date</th>
                    <th>Type</th>
                    <th>Admin</th>
                    <th>Reason</th>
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
<!-- DataTable --> 
<script src="dist/plugins/datatables/jquery.dataTables.min.js"></script> 
<script src="dist/plugins/datatables/dataTables.bootstrap.min.js"></script> 
<script>
  $(function () {
    $('#example1').DataTable()
    $('#example2').DataTable({
      'paging'      : true,
      'lengthChange': false,
      'searching'   : false,
      'ordering'    : true,
      'info'        : true,
      'autoWidth'   : false
    })
  })
</script>