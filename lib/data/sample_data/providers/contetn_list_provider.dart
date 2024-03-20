import 'package:flutter/material.dart';

class ContentListProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _modules;

  ContentListProvider(this._modules);

  List<Map<String, dynamic>> get modules => _modules;

  void updateModules(List<Map<String, dynamic>> newModules) {
    _modules = newModules;
    notifyListeners();
  }
}

List<Map<String, dynamic>> modules = [
  {
    "id": 124,
    "name": "Flutter Intro",
    "visible": 1,
    "summary": "",
    "summaryformat": 1,
    "section": 1,
    "hiddenbynumsections": 0,
    "uservisible": true,
    "modules": [
      {
        "id": 265,
        "url":
            "https://hslmsnew.headstartcloud.com/mod/resource/view.php?id=265",
        "name": "Flutter doc",
        "instance": 8,
        "contextid": 537,
        "visible": 1,
        "uservisible": true,
        "visibleoncoursepage": 1,
        "modicon":
            "https://hslmsnew.headstartcloud.com/theme/image.php/iomadboost/resource/1709782158/monologo?filtericon=1",
        "modname": "resource",
        "modplural": "Files",
        "availability": null,
        "indent": 0,
        "onclick": "",
        "afterlink": null,
        "customdata":
            "{\"displayoptions\":\"a:1:{s:10:\\\"printintro\\\";i:1;}\",\"display\":5}",
        "noviewlink": false,
        "completion": 2,
        "completiondata": {
          "state": 1,
          "timecompleted": 1707818585,
          "overrideby": null,
          "valueused": false,
          "hascompletion": true,
          "isautomatic": true,
          "istrackeduser": false,
          "uservisible": true,
          "details": [
            {
              "rulename": "completionview",
              "rulevalue": {"status": 1, "description": "View"}
            }
          ]
        },
        "downloadcontent": 1,
        "dates": [],
        "contents": [
          {
            "type": "file",
            "filename": "dummy.pdf",
            "filepath": "/",
            "filesize": 13264,
            "fileurl":
                "https://hslmsnew.headstartcloud.com/webservice/pluginfile.php/537/mod_resource/content/1/dummy.pdf?forcedownload=1",
            "timecreated": 1707817673,
            "timemodified": 1707817717,
            "sortorder": 1,
            "mimetype": "application/pdf",
            "isexternalfile": false,
            "userid": 2,
            "author": "Admin User",
            "license": "unknown"
          }
        ],
        "contentsinfo": {
          "filescount": 1,
          "filessize": 13264,
          "lastmodified": 1707817717,
          "mimetypes": ["application/pdf"],
          "repositorytype": ""
        }
      },
      {
        "id": 285,
        "url":
            "https://hslmsnew.headstartcloud.com/mod/resource/view.php?id=285",
        "name": "Flutter video",
        "instance": 13,
        "contextid": 641,
        "visible": 1,
        "uservisible": true,
        "visibleoncoursepage": 1,
        "modicon":
            "https://hslmsnew.headstartcloud.com/theme/image.php/iomadboost/resource/1709782158/monologo?filtericon=1",
        "modname": "resource",
        "modplural": "Files",
        "availability": null,
        "indent": 0,
        "onclick": "",
        "afterlink": null,
        "customdata":
            "{\"displayoptions\":\"a:1:{s:10:\\\"printintro\\\";i:1;}\",\"display\":1}",
        "noviewlink": false,
        "completion": 2,
        "completiondata": {
          "state": 0,
          "timecompleted": 1710313559,
          "overrideby": null,
          "valueused": false,
          "hascompletion": true,
          "isautomatic": true,
          "istrackeduser": false,
          "uservisible": true,
          "details": [
            {
              "rulename": "completionview",
              "rulevalue": {"status": 1, "description": "View"}
            }
          ]
        },
        "downloadcontent": 1,
        "dates": [],
        "contents": [
          {
            "type": "file",
            "filename": "Wildlife Windows 7 Sample Video.mp4",
            "filepath": "/",
            "filesize": 2172755,
            "fileurl":
                "https://hslmsnew.headstartcloud.com/webservice/pluginfile.php/641/mod_resource/content/1/Wildlife%20Windows%207%20Sample%20Video.mp4?forcedownload=1",
            "timecreated": 1710303105,
            "timemodified": 1710303119,
            "sortorder": 1,
            "mimetype": "video/mp4",
            "isexternalfile": false,
            "userid": 2,
            "author": "Admin User",
            "license": "unknown"
          }
        ],
        "contentsinfo": {
          "filescount": 1,
          "filessize": 2172755,
          "lastmodified": 1710303119,
          "mimetypes": ["video/mp4"],
          "repositorytype": ""
        }
      }
    ]
  },
  {
    "id": 125,
    "name": "Topic 2",
    "visible": 1,
    "summary": "",
    "summaryformat": 1,
    "section": 2,
    "hiddenbynumsections": 0,
    "uservisible": true,
    "modules": [
      {
        "id": 266,
        "url": "https://hslmsnew.headstartcloud.com/mod/scorm/view.php?id=266",
        "name": "Flutter SCORM",
        "instance": 1,
        "contextid": 538,
        "visible": 1,
        "uservisible": true,
        "visibleoncoursepage": 1,
        "modicon":
            "https://hslmsnew.headstartcloud.com/theme/image.php/iomadboost/scorm/1709782158/monologo?filtericon=1",
        "modname": "scorm",
        "modplural": "SCORM packages",
        "availability": null,
        "indent": 0,
        "onclick": "",
        "afterlink": null,
        "customdata":
            "{\"customcompletionrules\":{\"completionstatusrequired\":\"6\",\"completionscorerequired\":\"50\",\"completionstatusallscos\":\"0\"}}",
        "noviewlink": false,
        "completion": 2,
        "completiondata": {
          "state": 0,
          "timecompleted": 0,
          "overrideby": null,
          "valueused": false,
          "hascompletion": true,
          "isautomatic": true,
          "istrackeduser": false,
          "uservisible": true,
          "details": [
            {
              "rulename": "completionview",
              "rulevalue": {"status": 1, "description": "View"}
            },
            {
              "rulename": "completionstatusrequired",
              "rulevalue": {
                "status": 0,
                "description": "Complete or pass the activity"
              }
            },
            {
              "rulename": "completionusegrade",
              "rulevalue": {"status": 0, "description": "Receive a grade"}
            },
            {
              "rulename": "completionscorerequired",
              "rulevalue": {
                "status": 0,
                "description": "Receive a score of 50 or more"
              }
            }
          ]
        },
        "downloadcontent": 1,
        "dates": []
      }
    ]
  },
  {
    "id": 126,
    "name": "Topic 3",
    "visible": 1,
    "summary": "",
    "summaryformat": 1,
    "section": 3,
    "hiddenbynumsections": 0,
    "uservisible": true,
    "modules": [
      {
        "id": 280,
        "url":
            "https://hslmsnew.headstartcloud.com/mod/resource/view.php?id=280",
        "name": "Video",
        "instance": 12,
        "contextid": 579,
        "visible": 1,
        "uservisible": true,
        "visibleoncoursepage": 1,
        "modicon":
            "https://hslmsnew.headstartcloud.com/theme/image.php/iomadboost/resource/1709782158/monologo?filtericon=1",
        "modname": "resource",
        "modplural": "Files",
        "availability": null,
        "indent": 0,
        "onclick": "",
        "afterlink": null,
        "customdata":
            "{\"displayoptions\":\"a:1:{s:10:\\\"printintro\\\";i:1;}\",\"display\":\"1\"}",
        "noviewlink": false,
        "completion": 2,
        "completiondata": {
          "state": 1,
          "timecompleted": 1709199292,
          "overrideby": null,
          "valueused": false,
          "hascompletion": true,
          "isautomatic": true,
          "istrackeduser": false,
          "uservisible": true,
          "details": [
            {
              "rulename": "completionview",
              "rulevalue": {"status": 1, "description": "View"}
            }
          ]
        },
        "downloadcontent": 1,
        "dates": [],
        "contents": [
          {
            "type": "file",
            "filename": "Wildlife Windows 7 Sample Video.mp4",
            "filepath": "/",
            "filesize": 2172755,
            "fileurl":
                "https://hslmsnew.headstartcloud.com/webservice/pluginfile.php/579/mod_resource/content/2/Wildlife%20Windows%207%20Sample%20Video.mp4?forcedownload=1",
            "timecreated": 1709199201,
            "timemodified": 1709199276,
            "sortorder": 1,
            "mimetype": "video/mp4",
            "isexternalfile": false,
            "userid": 2,
            "author": "Admin User",
            "license": "unknown"
          }
        ],
        "contentsinfo": {
          "filescount": 1,
          "filessize": 2172755,
          "lastmodified": 1709199276,
          "mimetypes": ["video/mp4"],
          "repositorytype": ""
        }
      }
    ]
  },
  {
    "id": 127,
    "name": "Topic 4",
    "visible": 1,
    "summary": "",
    "summaryformat": 1,
    "section": 4,
    "hiddenbynumsections": 0,
    "uservisible": true,
    "modules": [
      {
        "id": 284,
        "url": "https://hslmsnew.headstartcloud.com/mod/scorm/view.php?id=284",
        "name": "Dialog SCORM",
        "instance": 3,
        "contextid": 623,
        "visible": 1,
        "uservisible": true,
        "visibleoncoursepage": 1,
        "modicon":
            "https://hslmsnew.headstartcloud.com/theme/image.php/iomadboost/scorm/1709782158/monologo?filtericon=1",
        "modname": "scorm",
        "modplural": "SCORM packages",
        "availability": null,
        "indent": 0,
        "onclick": "",
        "afterlink": null,
        "customdata":
            "{\"customcompletionrules\":{\"completionstatusrequired\":\"6\",\"completionscorerequired\":null,\"completionstatusallscos\":\"0\"}}",
        "noviewlink": false,
        "completion": 2,
        "completiondata": {
          "state": 0,
          "timecompleted": 0,
          "overrideby": null,
          "valueused": false,
          "hascompletion": true,
          "isautomatic": true,
          "istrackeduser": false,
          "uservisible": true,
          "details": [
            {
              "rulename": "completionview",
              "rulevalue": {"status": 1, "description": "View"}
            },
            {
              "rulename": "completionstatusrequired",
              "rulevalue": {
                "status": 0,
                "description": "Complete or pass the activity"
              }
            },
            {
              "rulename": "completionusegrade",
              "rulevalue": {"status": 0, "description": "Receive a grade"}
            }
          ]
        },
        "downloadcontent": 1,
        "dates": []
      },
      {
        "id": 286,
        "url": "https://hslmsnew.headstartcloud.com/mod/quiz/view.php?id=286",
        "name": "Flutter Quiz",
        "instance": 13,
        "contextid": 642,
        "visible": 1,
        "uservisible": true,
        "visibleoncoursepage": 1,
        "modicon":
            "https://hslmsnew.headstartcloud.com/theme/image.php/iomadboost/quiz/1709782158/monologo?filtericon=1",
        "modname": "quiz",
        "modplural": "Quizzes",
        "availability": null,
        "indent": 0,
        "onclick": "",
        "afterlink": null,
        "customdata":
            "{\"customcompletionrules\":{\"completionpassorattemptsexhausted\":[],\"completionminattempts\":\"0\"}}",
        "noviewlink": false,
        "completion": 2,
        "completiondata": {
          "state": 0,
          "timecompleted": 0,
          "overrideby": null,
          "valueused": false,
          "hascompletion": true,
          "isautomatic": true,
          "istrackeduser": false,
          "uservisible": true,
          "details": [
            {
              "rulename": "completionview",
              "rulevalue": {"status": 0, "description": "View"}
            },
            {
              "rulename": "completionusegrade",
              "rulevalue": {"status": 0, "description": "Receive a grade"}
            },
            {
              "rulename": "completionpassgrade",
              "rulevalue": {
                "status": 0,
                "description": "Receive a passing grade"
              }
            }
          ]
        },
        "downloadcontent": 1,
        "dates": []
      }
    ]
  }
];
