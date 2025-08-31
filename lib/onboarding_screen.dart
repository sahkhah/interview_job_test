import 'package:flutter/material.dart';
import 'package:job_interview_task/verify.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "image": 'images/image1.png',
      "title": "Join Challenge",
      "desc":
          "Jump into exciting quizzes and challenge your knowledge across various topics. Fun starts here!.",
    },
    {
      "image": 'images/image 2.png',
      "title": "Unlock Rewards",
      "desc":
          "Answer questions, rack up points, and win awesome prizes. The more you play, the more you earn!.",
    },
    {
      "image": 'images/image 3.png',
      "title": "Build Community",
      "desc": "Join a vibrant community of players, compete on scoreboards..",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemCount: onboardingData.length,
              itemBuilder:
                  (context, index) => Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(64.0),
                          bottomRight: Radius.circular(64.0),
                        ),
                        child: Image.asset(
                          onboardingData[index]['image']!,
                          width: MediaQuery.of(context).size.width,
                          fit: BoxFit.cover,
                          height: 485,
                        ),
                      ),

                      // Navigation Buttons
                      Container(
                        //margin: const EdgeInsets.only(top: 40.0),
                        child: Row(
                          //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Back Button (hidden on first page)
                            currentPage > 0
                                ? GestureDetector(
                                  onTap: () => previousPage(),
                                  child: Container(
                                    padding: const EdgeInsets.fromLTRB(
                                      20,
                                      10,
                                      20,
                                      10,
                                    ),
                                    margin: const EdgeInsets.only(
                                      top: 44,
                                      left: 22.0,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(color: Colors.white),
                                    ),
                                    child: Text(
                                      'Back',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                )
                                : const SizedBox(width: 70),

                            // Skip Button (hidden on last page)
                            currentPage != onboardingData.length - 1
                                ? GestureDetector(
                                  onTap: () => skipToLastPage(),
                                  child: Container(
                                    padding: const EdgeInsets.fromLTRB(
                                      20,
                                      10,
                                      20,
                                      10,
                                    ),
                                    margin: const EdgeInsets.only(
                                      top: 44,
                                      left: 225.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xffFFFFFF),
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(color: Colors.white),
                                    ),
                                    child: Text(
                                      'Skip',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xff222222),
                                      ),
                                    ),
                                  ),
                                )
                                : const SizedBox(width: 70),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 455.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            onboardingData.length,
                            (index) => buildDot(index: index),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 400.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              onboardingData[index]['title']!,
                              style: const TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff222222),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Text(
                                onboardingData[index]['desc']!,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xff595959),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Center(
                        child: GestureDetector(
                          onTap: currentPage == onboardingData.length - 1
                      ? () {
                        Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) =>
                                  VerifyOtpPage(),
                        ),
                      );
                        
                      }
                        : nextPage,
                          child: Container(
                            width: 300.0,
                            height: 50,
                            //padding: const EdgeInsets.fromLTRB(40, 20, 40, 20),
                            margin: const EdgeInsets.only(top: 650.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.0),
                              color: Color(0xffDDAA4F),
                            ),
                            child: currentPage == onboardingData.length - 1 ?  Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Get Started',
                                  style: TextStyle(
                                    color: Color(0xff222222),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                  ),
                                ),
                                Icon(Icons.arrow_right_alt_sharp, size: 16.0,),
                              ],
                            )  
                            : 
                             Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Next',
                                  style: TextStyle(
                                    color: Color(0xff222222),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                  ),
                                ),
                                Icon(Icons.arrow_right_alt_sharp, size: 16.0,),
                              ],
                            )  ,
                          ),
                        ),
                      ),
                     
                      const SizedBox(height: 30),
                    ],
                  ),
            ),
          ),

          // Next / Get Started Button
        ],
      ),
    );
  }

  Widget buildDot({required int index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 5),
      height: 7,
      width: currentPage == index ? 25 : 15,
      decoration: BoxDecoration(
        color:
            currentPage == index
                ? Color(0xffFFFFFF)
                : Color.fromRGBO(233, 233, 233, 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }

  void nextPage() {
    if (currentPage < onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  void skipToLastPage() {
    _pageController.jumpToPage(onboardingData.length - 1);
  }
}

 /* EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed:
                  currentPage == onboardingData.length - 1
                      ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Get Started clicked!")),
                        );
                      }
                      : nextPage,
              child: Text(
                currentPage == onboardingData.length - 1
                    ? "Get Started"
                    : "Next →",
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ), */
/* // Navigation Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back Button (hidden on first page)
                currentPage > 0
                    ? TextButton(
                      onPressed: previousPage,
                      child: const Text(
                        "← Back",
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    )
                    : const SizedBox(width: 70),

                // Skip Button (hidden on last page)
                currentPage != onboardingData.length - 1
                    ? TextButton(
                      onPressed: skipToLastPage,
                      child: const Text(
                        "Skip",
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    )
                    : const SizedBox(width: 70),
              ],
            ),
          ), */
/* class OnboardingContent extends StatelessWidget {
  final String image, title, desc;

  const OnboardingContent({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            desc,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
 */
