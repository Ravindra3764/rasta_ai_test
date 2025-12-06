import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rasta_ai/common/custom_background.dart';
import 'package:rasta_ai/helpers/AssetsHelper.dart';
import 'package:rasta_ai/helpers/alert_helper.dart';
import 'package:rasta_ai/helpers/hive_helper.dart';
import 'package:rasta_ai/helpers/navigate_helper.dart';
import 'package:rasta_ai/models/course_model.dart';
import 'package:rasta_ai/style/app_theme.dart';
import 'package:rasta_ai/view/add_course/add_course.dart';
import 'package:rasta_ai/view/course_details/course_details_viewmodel.dart';

class CourseDetails extends StatefulWidget {
  final CourseModel course;
  const CourseDetails({super.key, required this.course});

  @override
  State<CourseDetails> createState() => _CourseDetailsState();
}

class _CourseDetailsState extends State<CourseDetails> {
  CourseDetailsViewmodel courseDetailsViewmodel = CourseDetailsViewmodel();

  @override
  void initState() {
    super.initState();
    courseDetailsViewmodel.init(context: context);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => courseDetailsViewmodel,
      child: Consumer(
        builder: (context, viewmodel, child) {
          return Scaffold(
            body: CustomBackground(
              backgroundColor: AppTheme.background,
              isBackButtonShow: false,
              leftAndRightPadding: 0,

              isBottomPadding: false,

              child: Column(
                children: [
                  _buildHeader(widget.course),

                  Expanded(
                    child: Container(
                      color: AppTheme.background,
                      child: ListView(
                        padding: EdgeInsets.symmetric(horizontal: 14),
                        children: [
                          SizedBox(height: 24),
                          _buildScoreCard(widget.course),
                          const SizedBox(height: 24),
                          _buildDescription(widget.course),
                          const SizedBox(height: 24),
                          _buildActionButtons(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              /* child: Column(
                children: [
                  _buildHeader(widget.course),
                  Expanded(
                    child: Container(
                      color: Colors.white,
                      child: ListView(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        children: [
                          SizedBox(height: 24),
                          _buildScoreCard(widget.course),
                          const SizedBox(height: 24),
                          _buildDescription(),
                          const SizedBox(height: 24),
                          _buildActionButtons(),
                        ],
                      ),
                    ),
                  ),
                ],
              ), */
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(CourseModel course) {
    return Container(
      decoration: BoxDecoration(gradient: AppTheme.gradientButton),
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () {
              NavigatorHelper().pop();
            },

            icon: const Icon(Icons.close, color: AppTheme.background),
            padding: EdgeInsets.zero,
            alignment: Alignment.centerLeft,
          ),
          // const SizedBox(height: 16),
          Text(
            course.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.background.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              course.category,
              style: const TextStyle(
                color: AppTheme.background,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildScoreCard(CourseModel course) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo.shade50, Colors.purple.shade50],
        ),
        border: Border.all(color: Colors.indigo.shade100),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.emoji_events,
                    size: 24,
                    color: AppTheme.indigoshade700,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Course Score',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.indigoshade700,
                    ),
                  ),
                ],
              ),
              Text(
                '${course.title.length * course.lessons}',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.indigoshade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Title Length',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${course.title.length}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Lessons',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${course.lessons}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(CourseModel course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          course.description,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              NavigatorHelper()
                  .add(AddCourse(course: widget.course, isEdit: true))
                  .whenComplete(() {
                    courseDetailsViewmodel.getCourse(widget.course.id);
                  });
            },
            icon: const Icon(Icons.edit),
            label: const Text('Edit Course'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: Colors.indigo.shade600,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: () {
            courseDetailsViewmodel.openDeleteDialog(
              context,
              title: "Delete Course",
              description:
                  "Are you sure you want to remove this course permanently?",
              iconName: "ic_delete.svg",
              buttonText: "Delete",
              onPressed: () {
                HiveCourseHelper.deleteCourse(widget.course.id);
                NavigatorHelper().pop();
              },
            );
            // openConfirmDialog(context);
            /* HiveCourseHelper.deleteCourse(widget.course.id);
            NavigatorHelper().pop(); */
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(16),
            backgroundColor: Colors.red.shade50,
            foregroundColor: Colors.red.shade600,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Icon(Icons.delete),
        ),
      ],
    );
  }
}
