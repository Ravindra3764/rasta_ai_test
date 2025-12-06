import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rasta_ai/common/custom_background.dart';
import 'package:rasta_ai/helpers/navigate_helper.dart';
import 'package:rasta_ai/models/category_model.dart';
import 'package:rasta_ai/models/course_model.dart';
import 'package:rasta_ai/style/app_theme.dart';
import 'package:rasta_ai/view/Home/homepage_viewmodel.dart';
import 'package:rasta_ai/view/add_course/add_course.dart';
import 'package:rasta_ai/view/course_details/course_details.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  HomePageViewmodel homePageViewmodel = HomePageViewmodel();

  @override
  void initState() {
    super.initState();
    homePageViewmodel.init(context: context);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => homePageViewmodel,
      child: Consumer<HomePageViewmodel>(
        builder: (context, viewmodel, child) {
          return Scaffold(
            floatingActionButton: _buildFAB(),
            body: CustomBackground(
              iconBackTitle: "My Courses",
              leftAndRightPadding: 0,
              isBottomPadding: false,
              isShowBackIcon: false,
              isBackButtonShow: true,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  if (viewmodel.categories.isNotEmpty &&
                      viewmodel.originalCourses.isNotEmpty) ...[
                    _buildFilterCategory(viewmodel: viewmodel),
                  ],
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: TextField(
                      controller: viewmodel.searchController,
                      decoration: InputDecoration(
                        hintText: 'Search courses...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: viewmodel.searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  viewmodel.searchController.clear();
                                  viewmodel.onSearchChanged('');
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: AppTheme.borderColor),
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      color: Colors.grey.shade50,
                      child: viewmodel.allCourses.isNotEmpty
                          ? ListView.builder(
                              padding: const EdgeInsets.all(16),
                              itemCount: viewmodel.allCourses.length,

                              itemBuilder: (context, index) {
                                final course = viewmodel.allCourses[index];
                                return _buildCourseCard(
                                  course: viewmodel.allCourses[index],

                                  viewModel: viewmodel,
                                  onTap: () => NavigatorHelper()
                                      .add(CourseDetails(course: course))
                                      .whenComplete(() {
                                        viewmodel.loadCourses();
                                        viewmodel.loadAllData();
                                      }),
                                );
                              },
                            )
                          : emptyScreen(),
                    ),
                  ),
                  // (),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterCategory({required HomePageViewmodel viewmodel}) {
    return SizedBox(
      height: 64,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: viewmodel.categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final CategoryModel cat = viewmodel.categories[index];
            final bool selected = cat.name == viewmodel.selectedCategory;
            return GestureDetector(
              onTap: () => viewmodel.selectCategory(cat.name),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: selected ? AppTheme.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.borderColor),
                ),
                child: Center(
                  child: Text(
                    cat.name,
                    style: TextStyle(
                      color: selected ? Colors.black : AppTheme.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCourseCard({
    required CourseModel course,
    required HomePageViewmodel viewModel,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            course.description,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: AppTheme.gradientButton,
                        color: AppTheme.primary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.book, color: AppTheme.primary),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        // color: viewModel.getCategoryColor(course.category),
                        gradient: AppTheme.gradientButton,
                        color: AppTheme.primary.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        course.category,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                          // ),color: viewModel.getCategoryTextColor(
                          //   course.category,
                          // ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${course.lessons} lessons',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.emoji_events,
                            size: 16,
                            color: Colors.amber.shade600,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${course.title.length * course.lessons}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.amber.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFAB() {
    return FloatingActionButton(
      onPressed: () {
        NavigatorHelper().add(AddCourse()).whenComplete(() {
          homePageViewmodel.loadCourses();
        });
      },
      splashColor: Colors.red,
      backgroundColor: AppTheme.primary,
      child: const Icon(Icons.add, size: 28, color: AppTheme.background),
    );
  }

  Widget emptyScreen() {
    return Column(
      children: [
        Expanded(
          child: Container(
            color: Colors.grey.shade50,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.book,
                        size: 40,
                        color: Colors.grey.shade400,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'No courses yet',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Start building your learning journey by adding your first course',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
