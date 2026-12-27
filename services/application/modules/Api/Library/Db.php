<?php

/**
 * Raw MySQL connection for controllers that bypass Zend_Db.
 * Credentials come from the same DB_* environment variables as
 * settings/database.php.
 */
class Api_Library_Db {

	public static function connect() {
		$host = getenv( 'DB_HOST' ) ?: 'localhost';
		$port = getenv( 'DB_PORT' );
		if ( !empty( $port ) ) {
			$host = $host . ':' . $port;
		}

		$con = mysql_connect( $host, getenv( 'DB_USER' ) ?: 'root', getenv( 'DB_PASSWORD' ) ?: '' );
		mysql_select_db( getenv( 'DB_NAME' ) ?: 'feelo', $con );

		return $con;
	}
}
