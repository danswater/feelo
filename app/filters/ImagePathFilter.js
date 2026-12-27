yamba.App.filter( "ybImagePath", function( ) {

	// Storage paths are relative to the backend ("public/..."), sometimes with
	// a leading slash or "services/" already in front. Serve them from this host.
	return function( image ){

		if( typeof image == "undefined" || image == null || image == 'null'){
			return "";
		}

		image = image.toString();

		if( /^https?:\/\//i.test( image ) ){
			return image;
		}

		image = image.replace( /^\/+/, "" );

		if( /services/gi.test( image ) ){
			return "/" + image;
		}
		else{
			return "/services/" + image;
		}
	}

} );
