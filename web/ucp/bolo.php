<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if(!($player -> LoggedIn()))
{
	header('Location: login.php');
	die();
}

?>

<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>CrimeStar MDC</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> CrimeStar MDC</li>
        <li><i class="fa fa-angle-right"></i> BOLO</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="row">
        <div class="col-lg-9">
          <div class="box box-primary">
            <div class="box-header with-border">
              <h3 class="box-title">Be On the Lookout For</h3>
            </div>
            <!-- /.box-header -->
            <div class="box-body no-padding">
              
            <div class="col-lg-6 col-sm-6 m-b-3">
            <h4 class="text-black">Current Active BOLOs</h4>
            <div class="list-group"> 
		<a href="#" class="list-group-item list-group-item-action flex-column align-items-start">
              <div class="d-flex w-100 justify-content-between">
                <h5 class="mb-1">BOLO for Red Sultan</h5>
                <small>3 secs ago</small> </div>
              <p class="mb-1">Description here</p>
              <small>Intiated by Officer Unknown</small> </a>  </div>
              </div>
              <!-- /.mail-box-messages --> 
            </div>
            <!-- /.box-body -->
            <hr>
            <a href="#" class="btn btn-danger btn-block margin-bottom" style="width: 50%; margin: 5px">Create New BOLO</a>
	    <hr>
          </div>
          <!-- /. box --> 
        </div>
      </div>
      <!-- Main row --> 
    </div>
    <!-- /.content --> 

<?php
include 'includes/footer.php';
?>
