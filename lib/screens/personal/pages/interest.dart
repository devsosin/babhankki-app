import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:babhankki_app/services/personal/dto/interest_response.dart';
import 'package:babhankki_app/services/personal/interest_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InterestPage extends ConsumerStatefulWidget {
  final Function() onPressed;
  final Function() onPreviousPressed;

  InterestPage({required this.onPressed, required this.onPreviousPressed});

  @override
  ConsumerState<InterestPage> createState() => _InterestPageState();
}

class _InterestPageState extends ConsumerState<InterestPage> {
  static const MAX_INTERESTS = 15;
  List<InterestCategory> _interests = [];
  List<int> _selectedInterests = [];

  late LocalStorage localStorage;

  @override
  void initState() {
    super.initState();

    getLocalStorage();
    fetchInterests();
  }

  void fetchInterests() {
    final interestService = ref.read(interestServiceProvider);
    interestService.getInterests().then((interests) {
      setState(() {
        print('interests : $interests');
        _interests = interests.data.interests;
      });
    });
  }

  void clickInterest(int id) {
    setState(() {
      if (_selectedInterests.contains(id)) {
        _selectedInterests.remove(id);
      } else {
        _selectedInterests.add(id);
      }
    });
  }

  Future<void> saveInterests() async {
    final interestService = ref.read(interestServiceProvider);
    await interestService.saveInterests(_selectedInterests);

    await localStorage.setBool('interestTest', true);
  }

  Future<void> getLocalStorage() async {
    localStorage = await LocalStorage.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text('설문'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '관심사를 골라볼까요?',
                style: TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '비슷한 관심사를 가진 친구를 추천해드릴게요!',
                style: TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF808080),
                ),
              ),
              SizedBox(height: 8),
              Text(
                '${_selectedInterests.length} / $MAX_INTERESTS',
                style: TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 20),
              ..._interests.map((interest) => InterestCard(
                    interest: interest,
                    onPressed: (id) => clickInterest(id),
                    selectedInterests: _selectedInterests,
                  )),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ResponsiveButton(
                      onPressed: () {
                        widget.onPreviousPressed();
                      },
                      text: '이전',
                      backgroundColor: Theme.of(context).primaryColor,
                      textColor: Colors.white,
                    ),
                  ),
                  SizedBox(width: 10.0),
                  Expanded(
                    child: ResponsiveButton(
                      borderColor: _selectedInterests.length > 0
                          ? Colors.transparent
                          : Theme.of(context).primaryColor,
                      backgroundColor: _selectedInterests.length > 0
                          ? Theme.of(context).primaryColor
                          : Colors.white,
                      onPressed: () {
                        if (_selectedInterests.length > 0) {
                          saveInterests().then((_) {
                            widget.onPressed();
                          });
                        }
                      },
                      text: '다음',
                      textColor: _selectedInterests.length > 0
                          ? Colors.white
                          : Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InterestCard extends StatelessWidget {
  final InterestCategory interest;
  final Function(int) onPressed;
  final List<int> selectedInterests;

  InterestCard({
    required this.interest,
    required this.onPressed,
    required this.selectedInterests,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            interest.categoryName,
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 20),
          Wrap(
            // 넘치면 밑으로 내리기
            alignment: WrapAlignment.start,
            runAlignment: WrapAlignment.start,
            spacing: 10,
            runSpacing: 12,
            children: [
              ...interest.interests.map((interest) => InterestItem(
                    interest: interest,
                    isClicked: selectedInterests.contains(interest.id),
                    onPressed: onPressed,
                  )),
            ],
          ),
        ],
      ),
    );
  }
}

class InterestItem extends StatelessWidget {
  final Interest interest;
  final Function(int) onPressed;
  final bool isClicked;

  InterestItem(
      {required this.interest,
      required this.onPressed,
      required this.isClicked});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 버튼 클릭 시 동작
        onPressed(interest.id);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isClicked
              ? Theme.of(context).primaryColor.withOpacity(0.2)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                isClicked ? Theme.of(context).primaryColor : Color(0xFF9E9E9E),
          ),
        ),
        child: Text(
          interest.name,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color:
                isClicked ? Theme.of(context).primaryColor : Color(0xFF9E9E9E),
          ),
        ),
      ),
    );
  }
}
