import 'package:flutter/foundation.dart';

import 'ai_design_service.dart';
import 'design_style.dart';
import 'mock_data.dart';
import 'models.dart';

enum GenerationPhase { input, loading, swipe, results }

class AppController extends ChangeNotifier {
  AppController({required AiDesignService aiDesignService})
      : _aiDesignService = aiDesignService;

  final AiDesignService _aiDesignService;

  DesignModel currentDesign = sampleDesigns.first;
  DesignStyle? homeFilter;
  DesignStyle selectedStyle = DesignStyle.dark;
  String prompt = '';
  GenerationPhase generationPhase = GenerationPhase.input;
  List<DesignModel> generatedDesigns = [];
  final List<DesignModel> likedDesigns = [];
  final List<DesignModel> dislikedDesigns = [];
  int swipeIndex = 0;
  int buildStepIndex = 0;
  final Set<String> completedBuildStepIds = {};

  List<DesignModel> get homeDesigns {
    if (homeFilter == null) return sampleDesigns;
    return sampleDesigns.where((design) => design.style == homeFilter).toList();
  }

  DesignModel? get currentSwipeDesign {
    if (swipeIndex >= generatedDesigns.length) return null;
    return generatedDesigns[swipeIndex];
  }

  List<DesignModel> get resultDesigns =>
      likedDesigns.isEmpty ? generatedDesigns : likedDesigns;

  double get buildProgress =>
      completedBuildStepIds.length / buildSteps.length;

  bool get buildComplete => completedBuildStepIds.length == buildSteps.length;

  void setHomeFilter(DesignStyle? style) {
    homeFilter = style;
    notifyListeners();
  }

  void setPrompt(String value) {
    prompt = value;
    notifyListeners();
  }

  void setSelectedStyle(DesignStyle style) {
    selectedStyle = style;
    notifyListeners();
  }

  void seedGeneration(DesignModel design) {
    selectedStyle = design.style;
    prompt = '';
    generationPhase = GenerationPhase.input;
    notifyListeners();
  }

  Future<void> generateDesigns() async {
    generationPhase = GenerationPhase.loading;
    generatedDesigns = [];
    likedDesigns.clear();
    dislikedDesigns.clear();
    swipeIndex = 0;
    notifyListeners();

    final setup = await _aiDesignService.generateDesigns(
      prompt: prompt,
      style: selectedStyle,
    );

    generatedDesigns = setup.candidates;
    generationPhase = GenerationPhase.swipe;
    notifyListeners();
  }

  void swipeCurrent({required bool liked}) {
    final design = currentSwipeDesign;
    if (design == null) return;

    liked ? likedDesigns.add(design) : dislikedDesigns.add(design);
    if (swipeIndex < generatedDesigns.length - 1) {
      swipeIndex++;
    } else {
      generationPhase = GenerationPhase.results;
    }
    notifyListeners();
  }

  void selectDesignForBuild(DesignModel design) {
    currentDesign = design;
    buildStepIndex = 0;
    completedBuildStepIds.clear();
    notifyListeners();
  }

  void resetGeneration() {
    generationPhase = GenerationPhase.input;
    generatedDesigns = [];
    likedDesigns.clear();
    dislikedDesigns.clear();
    swipeIndex = 0;
    notifyListeners();
  }

  void setBuildStep(int index) {
    if (index < 0 || index >= buildSteps.length) return;
    buildStepIndex = index;
    notifyListeners();
  }

  void completeCurrentBuildStep() {
    completedBuildStepIds.add(buildSteps[buildStepIndex].id);
    if (buildStepIndex < buildSteps.length - 1) {
      buildStepIndex++;
    }
    notifyListeners();
  }

  void resetBuildMode() {
    buildStepIndex = 0;
    completedBuildStepIds.clear();
    notifyListeners();
  }
}

final appController = AppController(
  aiDesignService: const MockAiDesignService(),
);
