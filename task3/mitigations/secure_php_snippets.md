$allowed\_pages = \['include.php', 'file1.php', 'file2.php', 'file3.php'];

if (!in\_array($file, $allowed\_pages, true)) {

&#x20;   header('HTTP/1.1 403 Forbidden');

&#x20;   exit('Access Denied.');

}

