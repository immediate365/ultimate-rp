<?php
   require_once 'db.php';
?>

<?php
class player
{
  /*

    Checks for a User's Administrator status, Returning Bool.

  */
	function isAdmin($odb)
	{
		$SQL = $odb -> prepare("SELECT `adminlevel` FROM `users` WHERE `uid` = :id");
		$SQL -> execute(array(':id' => $_SESSION['ID']));
		$rank = $SQL -> fetchColumn(0);
		if ($rank > 1)
		{
			return true;
		}
		else
		{
			return false;
		}
	}
  /*

    isAdminGreaterThan -> Level

  */
  function fetchUserName($odb, $userId)
  {
	$stmt = $this->connect->prepare('SELECT username FROM users WHERE uid = :uid');
	$stmt->execute(array(
  		':uid' => $userId
  	));
	$targetuser = $stmt->fetch(PDO::FETCH_ASSOC);
	return $targetuser['username'];
  }

  function isAdminGreaterThan($odb, $level)
  {
    $SQL = $odb -> prepare("SELECT `adminlevel` from `users` WHERE `uid` = :id");
    $SQL -> execute(array(':id' => $_SESSION['ID']));
    $rank = $SQL -> fetchColumn(0);
    if ($rank >= $level)
    {
      return true;
    }
    else
    {
      return false;
    }
  }

  /*

    Checks if a user is logged in, Returning Bool.

  */
	function LoggedIn()
	{
		@session_start();
		if (isset($_SESSION['username'], $_SESSION['ID']))
		{
			return true;
		}
		else
		{
			return false;
		}
	}

  function isInGang($odb)
  {
    $SQL = $odb -> prepare("SELECT `gang` FROM `users` WHERE `uid` = :id");
    $SQL -> execute(array(':id' => $_SESSION['ID']));
    $gangStatus = $SQL -> fetchColumn(0);
    if ($gangStatus > -1)
    {
      return true;
    }
    else
    {
      return false;
    }
  }

  function isGangLeader($odb)
  {
    $SQL = $odb -> prepare("SELECT `gangrank` FROM `users` WHERE `uid` = :id");
    $SQL -> execute(array(':id' => $_SESSION['ID']));
    $gangLeaderStatus = $SQL -> fetchColumn(0);
    if ($gangLeaderStatus >= 5)
    {
      return true;
    }
    else
    {
      return false;
    }
  }

  function isInFaction($odb)
  {
    $SQL = $odb -> prepare("SELECT `faction` FROM `users` WHERE `uid` = :id");
    $SQL -> execute(array(':id' => $_SESSION['ID']));
    $factionStatus = $SQL -> fetchColumn(0);
    if ($factionStatus > -1)
    {
      return true;
    }
    else
    {
      return false;
    }
  }

  function isFactionLeader($odb)
  {
    $SQL = $odb -> prepare("SELECT `factionleader` FROM `users` WHERE `uid` = :id");
    $SQL -> execute(array(':id' => $_SESSION['ID']));
    $factionLeaderStatus = $SQL -> fetchColumn(0);
    if ($factionLeaderStatus == 1)
    {
      return true;
    }
    else
    {
      return false;
    }
  }
  function isVIP($odb)
  {
    $SQL = $odb -> prepare("SELECT `viplevel` FROM `users` WHERE `uid` = :id");
    $SQL -> execute(array(':id' => $_SESSION['ID']));
    return $SQL -> fetchColumn(0);
  }
  function LogCP($odb, $executer, $desc)
  {
    $SQL = $odb -> prepare("INSERT INTO `log_cp` (executer, description) VALUES (?,?)");
    $SQL->execute(array($executer, $desc));
  } 
  function formatName($name)
  {
    return str_replace("_", " ", $name);
  }
}
class statistics
{
  function getTotalUserCount($odb)
  {
    $SQL = $odb -> query("SELECT count(*) FROM `users`");
    return $SQL -> fetchColumn(0);    
  }

  function getTotalAdminCount($odb)
  {
    $SQL = $odb -> query("SELECT count(*) FROM `users` WHERE `adminlevel` > 1");
    return $SQL -> fetchColumn(0);    
  }

  function getTotalBannedCount($odb)
  {
    $SQL = $odb -> query("SELECT count(*) FROM `bans`");
    return $SQL -> fetchColumn(0);    
  }

  function getTotalVIPCount($odb)
  {
    $SQL = $odb -> query("SELECT count(*) FROM `users` WHERE `vippackage` > 1");
    return $SQL -> fetchColumn(0);    
  }
}
?>


























































