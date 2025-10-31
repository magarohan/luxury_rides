import 'package:flutter/material.dart';

class DocumentsPage
    extends
        StatelessWidget {
  const DocumentsPage({
    super.key,
  });

  Widget
  buildDocumentItem({
    required IconData
    icon,
    required Color
    color,
    required String
    title,
    String?
    subtitle,
    bool
        showArrow =
        true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: Icon(
            icon,
            color: color,
            size: 18,
          ),
          title: Text(
            title,
            style: TextStyle(
              color: Color(
                0xFFFFFFFF,
              ),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle:
              subtitle !=
                  null
              ? Text(
                  subtitle,
                  style: TextStyle(
                    fontFamily: "Inter",
                    color: Color(
                      0xFFB3B3B3,
                    ),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                )
              : null,
          trailing: showArrow
              ? const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(
                    0xFFD3A242,
                  ),
                  size: 16,
                )
              : null,
        ),
      ],
    );
  }

  @override
  Widget
  build(
    BuildContext
    context,
  ) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "Documents",
          style: TextStyle(
            color: Color(
              0xFFF5F5F5,
            ),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(
            context,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        children: [
          buildDocumentItem(
            icon: Icons.check_circle,
            color: Colors.green,
            title: "Profile photo",
          ),
          buildDocumentItem(
            icon: Icons.check_circle,
            color: Colors.green,
            title: "Citizenship",
          ),
          buildDocumentItem(
            icon: Icons.access_time,
            color: Colors.blue,
            title: "Driving license",
            subtitle: "Submitted, under review",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
            child: Text(
              "Honda City - 7AB5630TT",
              style: TextStyle(
                color: Color(
                  0xFFD3A242,
                ),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(
              Icons.error,
              color: Colors.red,
            ),
            title: Text(
              "Vehicle registration certificate",
              style: TextStyle(
                fontFamily: "Inter",
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            subtitle: Text(
              "The document you submitted are invalid or incorrect, hence wasn’t approved. Please submit your valid documents.",
              style: TextStyle(
                fontFamily: "Inter",
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 16,
            ),
          ),
          buildDocumentItem(
            icon: Icons.warning,
            color: Colors.amber,
            title: "Vehicle insurance",
            subtitle: "Update your vehicle insurance",
          ),
          buildDocumentItem(
            icon: Icons.access_time,
            color: Colors.blue,
            title: "Vehicle Details",
            subtitle: "Submitted, under review",
          ),
        ],
      ),
    );
  }
}
