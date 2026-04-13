import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:neho_app/infrastructure/models/responses/swipe_user_response_model.dart';

class MatchedProfileWidget extends StatelessWidget {
  final MatchedUser user;
  final bool current;

  const MatchedProfileWidget({
    super.key,
    required this.user,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: current ? null : 4,
      left: current ? null : 8,
      bottom: current ? 4 : null,
      right: current ? 8 : null,
      child: CachedNetworkImage(
        key: ValueKey(user.profilePicture ?? "${user.name}"),
        cacheManager: CachedNetworkImageProvider.defaultCacheManager,
        useOldImageOnUrlChange: true,
        width: (MediaQuery.of(context).size.width - 48) * 0.4,
        height: 172,
        imageUrl: user.profilePicture ?? "no image",
        imageBuilder: (context, imageProvider) => Transform.rotate(
          angle: current ? 0.16 : -0.15,
          child: Container(
            width: (MediaQuery.of(context).size.width - 48) * 0.4,
            height: 172,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
                side: BorderSide(color: Colors.white, width: 2),
              ),
              color: Color(0XFFFBE6FF),
              image:
                  user.profilePicture != null && user.profilePicture!.isNotEmpty
                  ? DecorationImage(image: imageProvider, fit: BoxFit.cover)
                  : null,
            ),
            child: Column(
              children: [
                Expanded(child: Container(),),
                Container(
                  width: double.infinity,
                  height: 40,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.vertical(
                        bottom: Radius.circular(12),
                      ),
                    ),
                    gradient: LinearGradient(
                      colors: [Colors.black, Colors.transparent],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        placeholder: (context, url) => Transform.rotate(
          angle: current ? 0.16 : -0.15,
          child: Container(
            width: (MediaQuery.of(context).size.width - 48) * 0.5,
            height: 212,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
              ),
              color: Color(0XFFFBE6FF),
            ),
            child: Center(child: CircularProgressIndicator()),
          ),
        ),
        errorWidget: (context, url, error) => Transform.rotate(
          angle: current ? 0.16 : -0.15,
          child: Container(
            width: (MediaQuery.of(context).size.width - 48) * 0.5,
            height: 212,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
              ),
              color: Color(0XFFFBE6FF),
            ),
            child: Center(child: CircularProgressIndicator()),
          ),
        ),
      ),
    );
  }
}
