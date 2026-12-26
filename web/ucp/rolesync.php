<?php
include __DIR__.'/vendor/autoload.php';
include 'includes/db.php';
use RestCord\DiscordClient;

function DiscordRoleFilter($roleid)
{
    if($roleid == '627068505921028126' || $roleid == '669674947114827776' || $roleid == '670015005508370436' || 
     $roleid == '670015844125900836' || $roleid == '700362086982877186' || $roleid == '702063958747643936' || $roleid == '712316162414739497' || $roleid == '718266022347538442') {
        return false;
     } // || $roleid == '627309991413415936' vippackage
     return true;
}

function ForumRoleFilter($roleid)
{
    if($roleid == 20 || $roleid == 27 || $roleid == 28 || $roleid == 21 || $roleid == 39 || $roleid == 31 || $roleid == 35 || $roleid == 37 || $roleid == 30)
    {
	 echo 'Filtering '.$roleid;
        return false;
    }
    return true;
}

if(isset($_POST['apikey']) && $_POST['apikey'] == 'REDACTED')
{
    echo 'API KEY SUCCESS';
    if(isset($_POST['user_id']))
    {
        // Update Roles.
        $stmt = $connect->prepare("SELECT discord, forumid, faction, helperlevel, regdate, hours FROM users WHERE uid = ? LIMIT 1");
        $stmt->execute(array($_POST['user_id']));
        $playerData = $stmt->fetch(PDO::FETCH_ASSOC);

        // Sort Discord roles first
        if($playerData['discord'] > 0)
        {
            echo '<hr>';
            $client = new DiscordClient(['token' => 'x']);
            $discordUser = $client->guild->getGuildMember(['guild.id' => 627056025987710997,'user.id' => (int) $playerData['discord']]);
            echo ' User roles <br>'; 
	
	     $currentRoles =  $discordUser->roles;
            $currentRoles = array_filter($currentRoles, "DiscordRoleFilter");
            if($playerData['helperlevel'] > 0)
            {
                array_push($currentRoles, '627068505921028126');
            }
            /*if($playerData['vippackage'] > 0)
            {
                array_push($currentRoles, '627309991413415936');
            }*/
            switch($playerData['faction'])
            {
                case 0: // Police 0,1,5,3,4,2,7,8,9,6
                {
                    array_push($currentRoles, '669674947114827776'); 
                    break;
                }
                case 1: // LSFMD
                {
                    array_push($currentRoles, '670015005508370436'); 
                    break;
                }
                case 5: // SAN
                {
                    array_push($currentRoles, '712316162414739497'); 
                    break; 
                }
                case 3: // GOV
                {
                    array_push($currentRoles, '702063958747643936'); 
                    break; 
                }
                case 4: // HITMAN
                {
                    break;
                }
                case 2: // FBI
                {
                    // FBI ROLE ID
                    break;
                }
                case 7: // ARMY
                {
                    array_push($currentRoles, '702063958747643936'); 
                    break; 
                }
                case 8: // judicial
                { 
                    break; 
                }
                case 9: // satr
                {
                    array_push($currentRoles, '670015844125900836'); 
                    break; 
                }
                case 6: // Sheriff
                {
                    array_push($currentRoles, '700362086982877186');
                    break;
                }

            }
            print_r($currentRoles);
	     $client->guild->modifyGuildMember(['guild.id' => 627056025987710997,'user.id' => (int) $playerData['discord'], 'roles' => array_values($currentRoles)]);
            echo '<br>';
        }
        if($playerData['forumid'] > 0)
        {
            echo '<hr>';
            $headers = array(
                'Content-type: application/x-www-form-urlencoded',
                'XF-Api-Key: REDACTED',
            );

            $url = 'https://ultimaterp.net/forum/index.php/api/users/'.$playerData['forumid'].'/?api_bypass_permissions=1';

            $ch = curl_init();
            curl_setopt_array($ch, array(
                CURLOPT_HTTPHEADER => $headers,
                CURLOPT_URL => $url,
                CURLOPT_POST => 0,
                CURLOPT_RETURNTRANSFER => true,
            ));

            $json = json_decode(curl_exec($ch));

            if(isset($json))
            {
		  if(isset($json->user->user_id))
                {
		      $userRoles = $json->user->secondary_group_ids;
		      //print_r($userRoles);
                    $userRoles = array_filter($userRoles, "ForumRoleFilter");
                    if($playerData['helperlevel'] > 0)
                    {
                        array_push($userRoles, 6);
                    }
                    switch($playerData['faction'])
                    {
                        case 0: // Police
                        {
                            array_push($userRoles, 20); 
                            break;
                        }
                        case 1: // LSFMD 0,1,5,3,4,2,7,8,9,6
                        {
                            array_push($userRoles, 27); 
                            break;
                        }
                        case 5: // SAN
                        {
                            array_push($userRoles, 28); 
                            break; 
                        }
                        case 3: // GOV
                        {
                            array_push($userRoles, 21); 
                            break; 
                        }
                        case 4: // HITMAN
                        {
                            break;
                        }
                        case 2: // FBI
                        {
                            array_push($userRoles, 39);
                            break;
                        }
                        case 7: // ARMY
                        {
                            array_push($userRoles, 31); 
                            break; 
                        }
                        case 8: // judicial
                        { 
                            array_push($userRoles, 35);
                            break; 
                        }
                        case 9: // satr
                        {
                            array_push($userRoles, 37); 
                            break; 
                        }
                        case 6: // Sheriff
                        {
                            array_push($userRoles, 30);
                            break;
                        }
                    }
                    //print_r($userRoles);

                    $headers = array(
                        'Content-type: application/x-www-form-urlencoded',
			   'XF-Api-User: '.$playerData['forumid'],
                        'XF-Api-Key: x',
                    );
        
                    $url = 'https://ultimaterp.net/forum/index.php/api/users/'.$playerData['forumid'].'/?api_bypass_permissions=1';
        	      echo '<hr>';
		      print_r($userRoles);
		      $groups = http_build_query(['secondary_group_ids' => array_values($userRoles)]);
		      print_r($groups);
                    $ch = curl_init();
                    curl_setopt_array($ch, array(
                        CURLOPT_HTTPHEADER => $headers,
                        CURLOPT_URL => $url,
                        CURLOPT_POST => 1,
                        CURLOPT_POSTFIELDS => $groups,
                        CURLOPT_RETURNTRANSFER => 1,
                    ));
		      print_r(json_encode($userRoles));
		      print_r(curl_exec($ch));
                    // Sort and sync roles
                }
            }
        }
    }
}
?>