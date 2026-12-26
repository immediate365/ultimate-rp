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
      <h1>Server Log List</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Log list</li>
      </ol>
    </div>
    
    <!-- Main content -->
    <div class="content">
      <div class="card">
      <div class="card-body">
        <h4 class="text-black m-t-3">View Server Logs</h4>
        <p>You can find administrative logs organized by cards here, or just use the drop down if you're in a hurry.</p>
	<div class ="row">
	<div class="col-md-12">
             <div class="box box-info">
                        <div class="box-header with-border">
                          <h3 class="box-title">Find Log(s)</h3>
                        </div>
                        <form action="logs.php" method="get">
                          <div class="box-body">
                            <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Log Type</label>

                                <div class="col-sm-6">
                                    <select name="log" class="form-control">
                                        <option value="0">Admin Logs</option>
                                        <option value ="1">Ban Logs</option>
                                        <option value ="2">Cheat Logs</option>
                                        <option value ="3">Contract Logs</option>
                                        <option value ="4">Dicebet Logs</option>
                                        <option value ="5">Faction Logs</option>
                                        <option value ="6">Gang Logs</option>
                                        <option value ="7">Transaction/Give Logs</option>
                                        <option value ="8">Cookie Logs</option>
                                        <option value ="9">Weapon Logs</option>
                                        <option value ="10">Money Logs</option>
                                        <option value ="11">Set Admin Logs</option>
                                        <option value ="12">Set Helper Logs</option>
                                        <option value ="13">Namechange Logs</option>
                                        <option value ="14">Namehistory Logs</option>
                                        <option value ="15">Property Logs</option>
                                        <option value ="16">Punishment Logs</option>
                                        <option value ="17">Referral Logs</option>
                                        <option value ="18">Setstat Logs</option>
                                        <option value ="19">VIP Logs</option>
					     <option value ="20">Dynamic Logs</option>
					     <option value ="21">Use cookie Log</option>

                                    </select>
                                </div>
				</br>
								<div class="col-sm-4">
          <div class="input-group">
            <input name="search" class="form-control" placeholder="" type="text">
            <span class="input-group-btn">
            <button type="submit" id="search-btn" class="btn btn-flat"><i class="fa fa-search"></i> </button>
            </span></div>
				</div>
                            </div>
                          <!-- /.box-body -->
                          <div class="box-footer">
                          </div>
                          <!-- /.box-footer -->
                        </form>
                      </div>
         </div>
</div>
	</div>
        <div class="row">
          <div class="col-lg-3 col-sm-6 m-b-3">
            <div class="col-img-hover">
              <div class="img-hover-st-3">
                <div class="imgbox"><img src="logimg/log_admin.png" alt=""></div>
                <div class="text">
                  <h3 class="f-20 m-b-2">General Admin Log</h3>
                  <p>You can find general admin logs here, basically anything admin related that isn't specific to other logs.</p>
                  <a class="btn btn-default" href="logs.php?log=0">View 'log_admin'</a></div>
              </div>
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