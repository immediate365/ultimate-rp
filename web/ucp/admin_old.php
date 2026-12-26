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

$stmt = $connect->prepare('SELECT adminlevel, reports, newbies, helprequests FROM users WHERE uid = :uid');
$stmt->execute(array(
  ':uid' => $_SESSION['ID']
  ));
$playerData = $stmt->fetch(PDO::FETCH_ASSOC);

function returnType($id)
{
	if($id == 2)
		return "<span style=\"color:#2DB496\">Junior Administrator</span>";
	else if($id == 3)
		return "<span style=\"color:#9ACD32\">General Administrator</span>";
	else if($id == 4)
		return "<span style=\"color:#FFA500\">Senior Administrator</span>";
	else if ($id == 5)
		return "<span style=\"color:#FF0000\">Head Administrator</span>";
	else if ($id == 6)
		return "<span style=\"color:#54ACD2\">General Manager</span>";
	else if ($id == 7)
		return "<span style=\"color:#77113A\">Assistant Management</span>";
	else if ($id == 8)
		return "<span style=\"color:#D400FF\">Management</span>";
}

?>

<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>Admin Bulletin Board</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Admin BB</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content"> 
      <!-- Small boxes (Stat box) -->
      <div class="row">
        <div class="col-lg-3"> 
          
          <!-- Profile Image -->
          <div class="box box-primary">
            <div class="box-profile"> <img class="profile-user-img img-responsive img-circle" src="../images/100skin/<?php echo $hData['skin'];?>.png" alt="User profile picture">
              <h3 class="profile-username text-center"><?php echo str_replace("_", " ", $_SESSION['username']); ?></h3>
              <p class="text-muted text-center"><?php echo returnType($playerData['adminlevel'])?></p>
              <ul class="nav nav-stacked sty1">
                <li><a href="#"><strong>Administrative Statistics</strong> <span class="pull-right"><strong><?php echo $playerData['reports']+$playerData['newbies']+$playerData['helprequests'];?></strong></span></a></li>
                <li><a href="#">Reports Accepted <span class="pull-right"><?php echo $playerData['reports']; ?></span></a></li>
                <li><a href="#">Newbie Replies <span class="pull-right"><?php echo $playerData['newbies']; ?></span></a></li>
                <li><a href="#">Help Requests <span class="pull-right"><?php echo $playerData['helprequests']; ?></span></a></li>
                <li><a href="#">Random Number <span class="pull-right"><?php echo rand(0, 100); ?></span></a></li>
              </ul>
              <a href="#" class="btn btn-primary btn-block" data-toggle="modal" data-target="#adminModal">Wow.</a> </div>
            <!-- /.box-body --> 
          </div>
          <!-- /.box --> 
        </div>
        <!-- /.col -->
         <div class="col-lg-6">
          <div class="info-box">
		You're still mad? relax, its just a curvy box. Really had no idea what to put in here either. So enjoy.
		<iframe id="ytplayer" type="text/html" width="640" height="360"
  src="https://www.youtube.com/embed/tqYvU6cVi2g"
  frameborder="0"></iframe>
          </div>
          </div>
        </div>
      </div>
      <!-- Main row --> 
    <!-- /.content --> 
<!-- Modal -->
<div class="modal fade" id="adminModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLabel" style="color: black;">Get the fuck out.</h5>
      </div>
      <div class="modal-body" style="color: red;">
        You're a nerd, you buttcheek. 
	</div>
      <div class="modal-footer">
        <button type="button" class="btn btn-danger" data-dismiss="modal">rupture my butthole</button>
      </div>
    </div>
  </div>
</div>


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