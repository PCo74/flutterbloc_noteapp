import 'package:flutter/material.dart';
import 'package:flutterbloc_noteapp/views/memos/memo_form_page.dart';
import 'package:flutterbloc_noteapp/models/domain.dart';
import 'package:flutterbloc_noteapp/models/memo.dart';
import 'package:flutterbloc_noteapp/widgets/picker_icon/icon_picker_icon_mapper.dart';
import 'package:url_launcher/url_launcher.dart';

class MemoTile extends StatelessWidget {
  final Memo memo;
  final Domain domain;

  const MemoTile({super.key, required this.memo, required this.domain});

  @override
  Widget build(BuildContext context) {
    final copyright = '${memo.author} ©${memo.release}';
    return ListTile(
      isThreeLine: true,
      iconColor: Color(domain.color),
      leading: Icon(IconPickerIconMapper.fromJson(domain.icon).data),
      title: Text(memo.title, style: Theme.of(context).textTheme.titleLarge),
      //subtitle: Text(memo.content),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(alignment: Alignment.topRight, child: Text(copyright)),
          Divider(),
          Text(memo.content),
          ?memo.link.isNotEmpty
              ? GestureDetector(
                  onTap: () async {
                    await launchUrl(Uri.parse(memo.link));
                  },
                  child: Row(
                    children: [
                      Icon(Icons.link),
                      Expanded(
                        child: Text(
                          memo.link,
                          style: const TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                )
              : null,

        Align(alignment:Alignment.bottomRight, 
        child: Wrap(children: _starsForRatings(memo.rating)))
        ],
        //child: Wrap(alignment: WrapAlignment.center ,children: _starsForRatings(memo.rating))),],
        //Wrap(children: _starsForRatings(memo.rating)),
        //],
      ),
      onTap: () {
        Navigator.push(context, MemoFormPage.route(memo: memo));
      },
    );
  }

  List<Icon> _starsForRatings(int rating) {
    {
      List<Icon> stars = [];
      for (int i = 0; i < rating; i++) {
        stars.add(Icon(Icons.star));
      }
      return stars;
    }
  }
}
