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
        <li><i class="fa fa-angle-right"></i> CrimeStar MDC Public Record </li>
        <li><i class="fa fa-angle-right"></i> Warrant</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="row">
        <div class="col-lg-9">
          <div class="box box-primary">
            <div class="box-header with-border">
              <h3 class="box-title">State of San Andreas Public Record </h3>
            </div>
            <!-- /.box-header -->
            <div class="box-body no-padding">
              
            <div class="col-lg-6 col-sm-6 m-b-3">
            <center><h4 class="text-black">Current Active Warrants</h4></center>
		<hr>
            <div class="list-group"> 
		<div class="list-group-item list-group-item-action flex-column align-items-start">
              <div class="d-flex w-100 justify-content-between">
                <h5 class="mb-1"><i class="icon-user"></i> Leone_DeAndre</h5>
                <small>Unknown secs ago</small> </div>
              <p class="mb-1"><br>Wanted For:
              <ul>
                <li>Murder</li>
                <li>Attempted Murder</li>
                <li>Other bullshit</li>
              </ul>
              </br></p>
              <small>Intiated by Officer L. DeAndre</small> </div> 

<div class="list-group-item list-group-item-action flex-column align-items-start">
              <div class="d-flex w-100 justify-content-between">
                <h5 class="mb-1"><i class="icon-user"></i> Leone_DeAndre</h5>
                <small>Unknown secs ago</small> </div>
              <p class="mb-1"><br>Wanted For:
              <ul>
                <li>Murder</li>
                <li>Attempted Murder</li>
                <li>Other bullshit</li>
              </ul>
              </br></p>
              <small>Intiated by Officer L. DeAndre</small> </div>

 </div>
              </div>
              <!-- /.mail-box-messages --> 
            </div>
            <!-- /.box-body -->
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
