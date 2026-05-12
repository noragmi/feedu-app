import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ShowDialogPrvicy extends StatelessWidget {
  const ShowDialogPrvicy({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),


      title:  Row( children: [Stack( 
        children: [
         Expanded(
          flex : 1,
           child: Text(
                title,
                style:  TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
         ),//Gap(1),
          //        Positioned(
            
          //  top: 15,
          //   right: 12,
          //   child: IconButton(
          //     style: IconButton.styleFrom(backgroundColor: Colors.grey.withValues(alpha:0.09)),
          //     splashRadius:5,
          //     onPressed: () {
          //       Navigator.pop(context);
          //     },
          //     icon:  Icon(Icons.close),
          //   ),
          // ),

           
        ],
      ),
  
      
      
      ]
      
      
      ,),

      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Text(
            description,
            style:  TextStyle(height: 1.5),
          ),
        ),
      ),
    );
  }
}

/*import 'package:flutter/material.dart';

class InfoDialog extends StatelessWidget {
  const InfoDialog({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [

          Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

               

                Text(
                  title,
                  style:  TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),


                ConstrainedBox(
                  constraints:  BoxConstraints(
                    maxHeight: 300,
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      description,
                      style:  TextStyle(
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),


                // SizedBox(
                //   width: double.infinity,
                //   child: ElevatedButton(
                //     onPressed: () {
                //       Navigator.pop(context);
                //     },
                //     child:  Text("Close"),
                //   ),
                // ),
              ],
            ),
          ),

          // X button
          Positioned(
            top: 15,
            right: 12,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding:  EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child:  Icon(
                  Icons.close,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
} */