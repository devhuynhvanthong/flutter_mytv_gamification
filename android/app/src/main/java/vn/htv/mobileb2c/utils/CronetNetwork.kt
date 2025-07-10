package vn.htv.mobileb2c.utils

//object CronetNetwork {
//
//    fun dataHttpsFactory(playerView: PlayerView): DataSource.Factory {
//
//        val networkPlayer: CronetEngine? = NetworkPlayer.createDefaultCronetEngine(
//            playerView.context,
//            Util.getUserAgent(playerView.context, "Multiscreen")
//        )
//
//        return  if (networkPlayer != null) {
//            val cronetDataSourceFactory: CronetDataSource.Factory = CronetDataSource.Factory(
//                networkPlayer, Executors.newFixedThreadPool(4)
//            )
//            DefaultDataSourceFactory(
//                playerView.context,
//                cronetDataSourceFactory
//            )
//        } else {
//            DefaultDataSourceFactory(
//                playerView.context,
//                Util.getUserAgent(playerView.context, "Multiscreen")
//            )
//        }
//    }
//
//
//}