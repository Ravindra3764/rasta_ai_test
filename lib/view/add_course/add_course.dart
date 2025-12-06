import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:rasta_ai/common/custom_background.dart';
import 'package:rasta_ai/common/custom_spinkit_circle.dart';
import 'package:rasta_ai/common/gradient_button.dart';
import 'package:rasta_ai/models/course_model.dart';
import 'package:rasta_ai/style/app_theme.dart';
import 'package:rasta_ai/view/add_course/add_course_viewmodel.dart';

class AddCourse extends StatefulWidget {
  final bool isEdit;
  final CourseModel? course;
  const AddCourse({super.key, this.isEdit = false, this.course});

  @override
  State<AddCourse> createState() => _AddCourseState();
}

class _AddCourseState extends State<AddCourse> {
  AddCourseViewmodel addCourseViewmodel = AddCourseViewmodel();

  @override
  void initState() {
    addCourseViewmodel.init(isEdit: widget.isEdit, course: widget.course);
    addCourseViewmodel.title.addListener(
      () => addCourseViewmodel.updateScore(),
    );
    addCourseViewmodel.numberOfLesson.addListener(
      () => addCourseViewmodel.updateScore(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => addCourseViewmodel,
      child: Consumer<AddCourseViewmodel>(
        builder: (context, viewmodel, child) {
          return Scaffold(
            body: CustomBackground(
              iconBackTitle: !widget.isEdit
                  ? "Add Course"
                  : widget.course?.title ?? "",
              isBottomPadding: false,
              leftAndRightPadding: 0,
              child: CustomSpinKitCircle(
                // isLoading: viewmodel.isLoading,
                child: Container(
                  color: AppTheme.background,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    // mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.all(12),
                          children: [
                            _buildTextField(
                              'Course Title',
                              viewmodel.title,
                              'Enter course title',
                            ),
                            const SizedBox(height: 24),
                            _buildTextField(
                              'Description',
                              viewmodel.description,
                              'Enter course description',
                              maxLines: 4,
                            ),
                            const SizedBox(height: 24),
                            _buildCategoryDropdown(),
                            const SizedBox(height: 24),
                            _buildTextField(
                              'Number of Lessons',
                              viewmodel.numberOfLesson,
                              '0',
                              isNumber: true,
                            ),
                            const SizedBox(height: 24),
                            _buildScorePreview(viewmodel),
                          ],
                        ),
                      ),
                      GoldenTextButton(
                        isEnabled: viewmodel.areAllFieldsFilled,
                        text: widget.isEdit ? "Edit" : "Add",
                        onPressed: () async {
                          viewmodel.addCourses();
                          Navigator.pop(context);
                        },
                        // buttonHeight: 60,
                        buttonWidth: MediaQuery.of(context).size.width - 16,
                      ),
                      const SizedBox(height: 36),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    String hint, {
    int maxLines = 1,
    bool isNumber = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,

          inputFormatters: [
            LengthLimitingTextInputFormatter(isNumber ? 3 : 999),
            isNumber
                ? FilteringTextInputFormatter.digitsOnly
                : FilteringTextInputFormatter.singleLineFormatter,
          ],
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: AppTheme.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppTheme.borderColor, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppTheme.borderColor, width: 2),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppTheme.focusBorderColor,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildScorePreview(AddCourseViewmodel viewmodel) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        border: Border.all(color: Colors.indigo.shade100, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.emoji_events,
                size: 18,
                color: AppTheme.indigoshade700,
              ),
              const SizedBox(width: 8),
              Text(
                'Score Preview',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.indigoshade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${viewmodel.scorePreview}',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Title length × Number of lessons',
            style: TextStyle(fontSize: 12, color: AppTheme.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Category',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.borderColor, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonFormField<String>(
            value:
                addCourseViewmodel.categories.any(
                  (c) => c.name == addCourseViewmodel.selectedCategoryAdd,
                )
                ? addCourseViewmodel.selectedCategoryAdd
                : null,

            dropdownColor: AppTheme.background,
            decoration: const InputDecoration(
              border: InputBorder.none,

              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            items: addCourseViewmodel.categories
                .map(
                  (cat) =>
                      DropdownMenuItem(value: cat.name, child: Text(cat.name)),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) {
                addCourseViewmodel.setSelectedCategoryAdd(value);
              }
            },
          ),
        ),
      ],
    );
  }
}
