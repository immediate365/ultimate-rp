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

?>
<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>Server Log List</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Donations</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="card">
      <div class="card-body">
        <h4 class="text-black m-t-3">Search by Order ID</h4>
        <p>You can search a donation by its Order ID.</p>
	<div class ="row">
	<div class="col-md-12">
	<div class="box box-info">
		<div class="box-header with-border">
			<h3 class="box-title">Enter Order ID</h3>
		</div>
		<form action="list_order.php" method="get">
		<div class="box-body">
			<div class="form-group">
				<label for="inputEmail3" class="col-sm-2 control-label">Enter search query</label>
				</br>
				<div class="col-sm-4">
          			<div class="input-group">
				<input name="search" class="form-control" placeholder="#Order" type="text">
			            <span class="input-group-btn">
			            <button type="submit" id="search-btn" class="btn btn-flat"><i class="fa fa-search"></i> </button>
			            </span></div>
							</div>
			            </div>
                      <!-- /.box-body -->
                      <div class="box-footer">
                      </div>
                      <!-- /.box-footer -->
                    </form>                  </div>
		<div class="box-header with-border">
			<h3 class="box-title">List all</h3>
		</div>
		<form action="list_order.php">
			<button type="submit" class="btn btn-info">View all orders</button>
		</form>


         </div>
	</div>
</div>
</div>
<!-- Main row --> 
</div>
<!-- /.content --> 
</div>
<!-- /.content-wrapper -->

<?php
include 'includes/footer.php';
?>