<?php defined('_ENGINE') or die('Access Denied');

$host     = getenv( 'DB_HOST' ) ?: 'localhost';
$port     = getenv( 'DB_PORT' );
$db       = getenv( 'DB_NAME' ) ?: 'feelo';
$username = getenv( 'DB_USER' ) ?: 'root';
$password = getenv( 'DB_PASSWORD' ) ?: '';

if ( !empty( $port ) ) {
  $host = $host . ':' . $port;
}

return array (
  'adapter' => 'mysqli',
  'params' =>
  array (
    'host'             => $host,
    'username'         => $username,
    'password'         => $password,
    'dbname'           => $db,
    'charset'          => 'UTF8',
    'adapterNamespace' => 'Zend_Db_Adapter',
  ),
  'isDefaultTableAdapter' => true,
  'tablePrefix'           => 'engine4_',
  'tableAdapterClass'     => 'Engine_Db_Table',
); ?>