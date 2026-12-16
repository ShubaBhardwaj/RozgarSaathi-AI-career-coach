import 'dart:convert';
import 'dart:io';
import 'dart:math';

import '../generated/protocol.dart';

/// AI career-coach features for RozgarSaathi.
///
/// When a `GEMINI_API_KEY` environment variable is configured on the server
/// (for example as a secret on Serverpod Cloud), matching, resume fixes and
/// interview feedback are generated with Google's Gemini API. Without a key,
/// a built-in offline engine inside the Serverpod backend does the work:
/// skill extraction against a curated skill dictionary, keyword-overlap
/// scoring, a role-wise interview question bank, and answer evaluation by
/// coverage of the points a strong answer should make. The app always works
/// and shows which engine answered.
class CareerService {
  static String? get _geminiKey {
    final key = Platform.environment['GEMINI_API_KEY'];
    if (key == null || key.trim().isEmpty) return null;
    return key.trim();
  }

  static Future<String?> _gemini(String prompt) async {
    final key = _geminiKey;
    if (key == null) return null;
    final model = Platform.environment['GEMINI_MODEL'] ?? 'gemini-2.0-flash';
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 20);
    try {
      final uri = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/'
        '$model:generateContent?key=$key',
      );
      final request = await client.postUrl(uri);
      request.headers.contentType = ContentType.json;
      request.write(
        jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt},
              ],
            },
          ],
          'generationConfig': {'temperature': 0.4, 'maxOutputTokens': 1600},
        }),
      );
      final response = await request.close().timeout(
        const Duration(seconds: 45),
      );
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode != 200) return null;
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final candidates = decoded['candidates'] as List<dynamic>?;
      if (candidates == null || candidates.isEmpty) return null;
      final parts =
          (candidates.first as Map<String, dynamic>)['content']?['parts']
              as List<dynamic>?;
      if (parts == null || parts.isEmpty) return null;
      final text = (parts.first as Map<String, dynamic>)['text'] as String?;
      if (text == null || text.trim().isEmpty) return null;
      return text.trim();
    } catch (_) {
      return null;
    } finally {
      client.close(force: true);
    }
  }

  // ---------------------------------------------------------------------------
  // Resume - JD match + resume fixer
  // ---------------------------------------------------------------------------

  static Future<MatchResult> matchResume(
    String role,
    String resume,
    String jobDescription,
  ) async {
    final gemini = await _gemini(
      'You are RozgarSaathi, an AI career coach for freshers. Match this '
      'resume against the job description for the role "$role". Reply with '
      'ONLY a JSON object, no markdown fences: {"score": 0-100, '
      '"matchedSkills": [...], "missingSkills": [...], "strengths": [...], '
      '"improvements": [concrete resume fixes for this job], '
      '"improvedSummary": "rewritten 3-line professional summary tailored '
      'to this job, using only facts from the resume"}.\n\n'
      'RESUME:\n$resume\n\nJOB DESCRIPTION:\n$jobDescription',
    );
    if (gemini != null) {
      final parsed = _parseMatch(gemini);
      if (parsed != null) return parsed;
    }
    return _offlineMatch(role, resume, jobDescription);
  }

  static MatchResult? _parseMatch(String text) {
    try {
      final start = text.indexOf('{');
      final end = text.lastIndexOf('}');
      if (start < 0 || end <= start) return null;
      final map =
          jsonDecode(text.substring(start, end + 1)) as Map<String, dynamic>;
      List<String> list(String key) =>
          ((map[key] ?? []) as List).map((e) => '$e').toList();
      return MatchResult(
        score: (map['score'] as num).toInt().clamp(0, 100),
        matchedSkills: list('matchedSkills'),
        missingSkills: list('missingSkills'),
        strengths: list('strengths'),
        improvements: list('improvements'),
        improvedSummary: (map['improvedSummary'] ?? '') as String,
        engine: 'gemini',
      );
    } catch (_) {
      return null;
    }
  }

  /// Curated skill dictionary: canonical name -> aliases to search for.
  static const _skills = <String, List<String>>{
    'React Native': ['react native'],
    'React': ['react.js', 'reactjs', 'react '],
    'Flutter': ['flutter'],
    'Dart': ['dart'],
    'JavaScript': ['javascript', 'js'],
    'TypeScript': ['typescript', 'ts'],
    'Node.js': ['node.js', 'nodejs', 'node '],
    'Express': ['express'],
    'Next.js': ['next.js', 'nextjs'],
    'HTML': ['html'],
    'CSS': ['css'],
    'Tailwind CSS': ['tailwind'],
    'Redux': ['redux'],
    'Python': ['python'],
    'Java': ['java'],
    'C++': ['c++'],
    'SQL': ['sql'],
    'PostgreSQL': ['postgresql', 'postgres'],
    'MySQL': ['mysql'],
    'MongoDB': ['mongodb', 'mongo'],
    'Redis': ['redis'],
    'Firebase': ['firebase'],
    'REST APIs': ['rest api', 'restful', 'apis'],
    'GraphQL': ['graphql'],
    'Git': ['git', 'github'],
    'Docker': ['docker'],
    'AWS': ['aws', 'amazon web services'],
    'CI/CD': ['ci/cd', 'github actions'],
    'Socket.io': ['socket.io', 'websockets', 'websocket'],
    'Machine Learning': ['machine learning', 'ml models'],
    'Deep Learning': ['deep learning'],
    'LLMs': ['llm', 'large language model'],
    'RAG': ['rag', 'retrieval augmented'],
    'LangChain': ['langchain'],
    'Gemini API': ['gemini'],
    'OpenAI API': ['openai', 'gpt'],
    'Vector Databases': ['vector database', 'vector db', 'pinecone', 'chroma'],
    'Prompt Engineering': ['prompt engineering'],
    'AI Agents': ['ai agent', 'agents', 'agentic'],
    'Data Structures': ['data structures', 'dsa'],
    'Algorithms': ['algorithms'],
    'OOP': ['oop', 'object oriented', 'object-oriented'],
    'Testing': ['unit test', 'testing', 'jest'],
    'Agile': ['agile', 'scrum'],
    'Communication': ['communication'],
    'Problem Solving': ['problem solving', 'problem-solving'],
    'Kotlin': ['kotlin'],
    'Android': ['android'],
    'iOS': ['ios'],
    'Serverpod': ['serverpod'],
    'Prisma': ['prisma'],
    'Supabase': ['supabase'],
    'Linux': ['linux'],
    'Figma': ['figma'],
  };

  static Set<String> _extractSkills(String text) {
    final lower = text.toLowerCase();
    final found = <String>{};
    _skills.forEach((skill, aliases) {
      for (final alias in aliases) {
        final pattern = RegExp(
          '(?<![a-z0-9])${RegExp.escape(alias.trim())}(?![a-z0-9])',
        );
        if (pattern.hasMatch(lower)) {
          found.add(skill);
          break;
        }
      }
    });
    return found;
  }

  static MatchResult _offlineMatch(
    String role,
    String resume,
    String jobDescription,
  ) {
    final resumeSkills = _extractSkills(resume);
    final jdSkills = _extractSkills(jobDescription);
    final matched = jdSkills.intersection(resumeSkills).toList()..sort();
    final missing = jdSkills.difference(resumeSkills).toList()..sort();

    final skillScore = jdSkills.isEmpty
        ? 50.0
        : matched.length / jdSkills.length * 100;

    // Keyword overlap as a secondary signal.
    Set<String> words(String t) => RegExp(
      r'[a-z][a-z\-]{3,}',
    ).allMatches(t.toLowerCase()).map((m) => m.group(0)!).toSet();
    final jdWords = words(jobDescription);
    final resumeWords = words(resume);
    final overlap = jdWords.isEmpty
        ? 0.5
        : jdWords.intersection(resumeWords).length / jdWords.length;
    final score = (skillScore * 0.75 + overlap * 100 * 0.25).round().clamp(
      5,
      98,
    );

    final strengths = <String>[
      if (matched.isNotEmpty)
        'Your resume already shows ${matched.length} skill(s) this job asks '
            'for: ${matched.take(6).join(', ')}.',
      if (RegExp(r'\d+%|\d+x|\d+\+').hasMatch(resume))
        'You have numbers in your resume — quantified impact is exactly '
            'what recruiters scan for.',
      if (resume.toLowerCase().contains('project'))
        'Projects are mentioned — for a fresher, projects carry more '
            'weight than coursework.',
      if (resume.toLowerCase().contains('github'))
        'GitHub is linked, so a recruiter can verify your work in one click.',
    ];
    if (strengths.isEmpty) {
      strengths.add(
        'The base is there — now tailor it to this specific job using the '
        'fixes below.',
      );
    }

    final improvements = <String>[
      if (missing.isNotEmpty)
        'Missing skills for this job: ${missing.take(6).join(', ')}. If you '
            'have used any of these in a project, add them explicitly — '
            'recruiters and ATS search by keyword.',
      'Mirror the job title "$role" in your resume headline/summary so the '
          'match is obvious in the first 6 seconds.',
      'Rewrite project bullets as: what you built + tech used + result with '
          'a number (users, speed, accuracy, time saved).',
      'Move the most relevant project to the top and keep the resume to '
          'one page.',
      if (!RegExp(r'\d+%|\d+x|\d+\+').hasMatch(resume))
        'Add at least 2-3 numbers: hackathon rank, users, API response '
            'time, lines of code, anything measurable.',
      'Add live demo + GitHub links for every project, and check they open '
          'without login.',
    ];

    final topSkills = matched.isEmpty
        ? resumeSkills.take(4).join(', ')
        : matched.take(5).join(', ');
    final improvedSummary =
        '$role aspirant with hands-on project experience in $topSkills. '
        'Built and shipped real applications end to end — from designing '
        'the backend and APIs to polished, responsive frontends. Quick '
        'learner who has already worked with the core stack this role '
        'needs (${matched.isEmpty ? topSkills : matched.take(3).join(', ')}), '
        'and is ready to contribute from day one while growing with the '
        'team.';

    return MatchResult(
      score: score,
      matchedSkills: matched,
      missingSkills: missing,
      strengths: strengths,
      improvements: improvements,
      improvedSummary: improvedSummary,
      engine: 'offline',
    );
  }

  // ---------------------------------------------------------------------------
  // Interview practice
  // ---------------------------------------------------------------------------

  static Future<List<InterviewQuestion>> interviewQuestions(
    String role,
    String level,
    int count,
  ) async {
    final wanted = count.clamp(1, 10);
    final gemini = await _gemini(
      'Create $wanted interview practice questions for a $level candidate '
      'applying for "$role". Mix technical, project and HR questions. Reply '
      'with ONLY a JSON array, no markdown fences. Each item: '
      '{"question": "...", "category": "Technical|Project|HR", '
      '"hint": "how to approach it", "idealPoints": ["point a strong '
      'answer covers", ...]}.',
    );
    if (gemini != null) {
      final parsed = _parseQuestions(gemini);
      if (parsed.isNotEmpty) return parsed.take(wanted).toList();
    }
    return _offlineQuestions(role, wanted);
  }

  static List<InterviewQuestion> _parseQuestions(String text) {
    try {
      final start = text.indexOf('[');
      final end = text.lastIndexOf(']');
      if (start < 0 || end <= start) return [];
      final decoded = jsonDecode(text.substring(start, end + 1)) as List;
      return decoded.map((item) {
        final map = item as Map<String, dynamic>;
        return InterviewQuestion(
          question: map['question'] as String,
          category: (map['category'] ?? 'Technical') as String,
          hint: (map['hint'] ?? '') as String,
          idealPoints: ((map['idealPoints'] ?? []) as List)
              .map((e) => '$e')
              .toList(),
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }

  static InterviewQuestion _q(
    String question,
    String category,
    String hint,
    List<String> idealPoints,
  ) => InterviewQuestion(
    question: question,
    category: category,
    hint: hint,
    idealPoints: idealPoints,
  );

  static final _questionBank = <String, List<InterviewQuestion>>{
    'react native': [
      _q(
        'How does React Native render UI on Android and iOS?',
        'Technical',
        'Talk about the bridge / new architecture and native components.',
        ['native components', 'javascript', 'bridge or JSI', 'performance'],
      ),
      _q(
        'How do you handle navigation and state in a React Native app?',
        'Technical',
        'Name your navigation library and state approach with a reason.',
        ['react navigation', 'state', 'context or redux', 'screens'],
      ),
      _q(
        'Tell me about the most difficult bug you fixed in a mobile app.',
        'Project',
        'Use STAR: situation, task, action, result.',
        ['problem', 'debugging steps', 'root cause', 'result'],
      ),
      _q(
        'How would you make a list of 10,000 items scroll smoothly?',
        'Technical',
        'FlatList, keys, memoization, avoiding re-renders.',
        ['flatlist', 'virtualization', 'memo', 'key extractor'],
      ),
    ],
    'frontend': [
      _q(
        'Explain the difference between state and props in React.',
        'Technical',
        'Who owns the data, and which direction does it flow?',
        ['props are read-only', 'state is internal', 'data flows down'],
      ),
      _q(
        'How do you optimize a slow web page?',
        'Technical',
        'Measure first, then bundle, images, caching, lazy loading.',
        ['measure', 'code splitting', 'lazy loading', 'caching', 'images'],
      ),
      _q(
        'Tell me about a UI you built that you are proud of.',
        'Project',
        'What was hard: layout, responsiveness, state, or performance?',
        ['problem', 'approach', 'responsive', 'result'],
      ),
      _q(
        'What happens when you type a URL in the browser and press Enter?',
        'Technical',
        'DNS, TCP, TLS, HTTP request, rendering.',
        ['dns', 'tcp', 'https', 'server response', 'rendering'],
      ),
    ],
    'backend': [
      _q(
        'How do you design a REST API for a new feature?',
        'Technical',
        'Resources, methods, status codes, auth, validation.',
        ['resources', 'http methods', 'status codes', 'authentication'],
      ),
      _q(
        'SQL vs NoSQL — how do you choose?',
        'Technical',
        'Data shape, relations, consistency, scale.',
        ['relations', 'schema', 'consistency', 'scaling'],
      ),
      _q(
        'How do you secure an API?',
        'Technical',
        'Auth, hashing, rate limiting, input validation, HTTPS.',
        ['authentication', 'password hashing', 'rate limiting', 'validation'],
      ),
      _q(
        'Tell me about a backend system you built end to end.',
        'Project',
        'Architecture, database choice, hardest part, result.',
        ['architecture', 'database', 'api', 'result'],
      ),
    ],
    'ai': [
      _q(
        'Explain RAG in simple words. When would you use it?',
        'Technical',
        'Retrieval + generation; fresh/private data, fewer hallucinations.',
        ['retrieval', 'embeddings', 'vector database', 'context', 'llm'],
      ),
      _q(
        'What is an AI agent, and how is it different from a chatbot?',
        'Technical',
        'Tools, planning, multi-step actions, memory.',
        ['tools', 'planning', 'actions', 'memory'],
      ),
      _q(
        'How do you reduce hallucinations in an LLM app?',
        'Technical',
        'Grounding, citations, temperature, evaluation.',
        ['grounding', 'retrieval', 'temperature', 'evaluation'],
      ),
      _q(
        'Tell me about an AI project you built. What was your pipeline?',
        'Project',
        'Data in, processing, model/API, output, what you measured.',
        ['pipeline', 'api or model', 'data', 'result'],
      ),
    ],
  };

  static final _generalQuestions = [
    _q(
      'Tell me about yourself.',
      'HR',
      'Present, past, future — in 90 seconds, ending with why this role.',
      ['background', 'skills', 'projects', 'why this role'],
    ),
    _q(
      'Why should we hire you as a fresher?',
      'HR',
      'Proof of work beats promises: projects, speed of learning, attitude.',
      ['projects', 'learning speed', 'teamwork', 'commitment'],
    ),
    _q(
      'Describe a time you learned a new technology quickly.',
      'HR',
      'What you built with it matters more than the course name.',
      ['what you learned', 'how you learned', 'what you built', 'result'],
    ),
    _q(
      'Where do you see yourself in 2 years?',
      'HR',
      'Growth inside this kind of role, not a different company.',
      ['skills growth', 'responsibility', 'contribution'],
    ),
  ];

  static List<InterviewQuestion> _offlineQuestions(String role, int count) {
    final lower = role.toLowerCase();
    var bank = _generalQuestions;
    for (final entry in _questionBank.entries) {
      if (lower.contains(entry.key) ||
          (entry.key == 'ai' &&
              (lower.contains('agent') || lower.contains('rag')))) {
        bank = entry.value;
        break;
      }
    }
    if (lower.contains('full stack') || lower.contains('fullstack')) {
      bank = [..._questionBank['frontend']!, ..._questionBank['backend']!];
    }
    final all = [...bank, ..._generalQuestions];
    final random = Random(role.length + count);
    all.shuffle(random);
    // Keep one HR question in every set.
    final picked = all.take(count).toList();
    if (!picked.any((q) => q.category == 'HR') && picked.isNotEmpty) {
      picked[picked.length - 1] = _generalQuestions.first;
    }
    return picked;
  }

  static Future<AnswerFeedback> evaluateAnswer(
    String role,
    String question,
    String answer,
    List<String> idealPoints,
  ) async {
    final gemini = await _gemini(
      'You are an interview coach. A candidate for "$role" was asked: '
      '"$question"\nTheir answer: "$answer"\nEvaluate it. Reply with ONLY a '
      'JSON object, no markdown fences: {"score": 0-100, "strengths": [...], '
      '"gaps": [...], "improvedAnswer": "a stronger version of their '
      'answer in first person, keeping their facts"}.',
    );
    if (gemini != null) {
      final parsed = _parseFeedback(gemini);
      if (parsed != null) return parsed;
    }
    return _offlineFeedback(question, answer, idealPoints);
  }

  static AnswerFeedback? _parseFeedback(String text) {
    try {
      final start = text.indexOf('{');
      final end = text.lastIndexOf('}');
      if (start < 0 || end <= start) return null;
      final map =
          jsonDecode(text.substring(start, end + 1)) as Map<String, dynamic>;
      List<String> list(String key) =>
          ((map[key] ?? []) as List).map((e) => '$e').toList();
      return AnswerFeedback(
        score: (map['score'] as num).toInt().clamp(0, 100),
        strengths: list('strengths'),
        gaps: list('gaps'),
        improvedAnswer: (map['improvedAnswer'] ?? '') as String,
        engine: 'gemini',
      );
    } catch (_) {
      return null;
    }
  }

  static AnswerFeedback _offlineFeedback(
    String question,
    String answer,
    List<String> idealPoints,
  ) {
    final lower = answer.toLowerCase();
    final covered = <String>[];
    final missed = <String>[];
    for (final point in idealPoints) {
      final keywords = point
          .toLowerCase()
          .split(RegExp(r'[^a-z]+'))
          .where((w) => w.length > 3);
      final hit = keywords.any((w) => lower.contains(w));
      (hit ? covered : missed).add(point);
    }
    final wordCount = answer.trim().split(RegExp(r'\s+')).length;
    final hasExample =
        lower.contains('example') ||
        lower.contains('project') ||
        lower.contains('built');
    final hasNumber = RegExp(r'\d').hasMatch(answer);

    var score = idealPoints.isEmpty
        ? 50
        : (covered.length / idealPoints.length * 70).round();
    if (wordCount >= 60) score += 15;
    if (wordCount >= 120) score += 5;
    if (hasExample) score += 5;
    if (hasNumber) score += 5;
    score = score.clamp(5, 97);

    final strengths = <String>[
      if (covered.isNotEmpty)
        'You covered: ${covered.join(', ')} — these are points interviewers '
            'listen for.',
      if (wordCount >= 60)
        'Good length — detailed enough to show depth, not a one-liner.',
      if (hasExample)
        'You gave a concrete example/project reference. That is what '
            'separates freshers who get shortlisted.',
      if (hasNumber) 'Numbers make your answer believable. Keep doing that.',
    ];
    if (strengths.isEmpty) {
      strengths.add('You attempted the question — now add structure below.');
    }

    final gaps = <String>[
      if (missed.isNotEmpty)
        'Missing points a strong answer covers: ${missed.join(', ')}.',
      if (wordCount < 60)
        'Too short. Aim for 60-120 words: definition, how it works, one '
            'example from your project.',
      if (!hasExample)
        'No example. Add one line from your own project — "In my project '
            'X, I used this to...".',
      'End with a one-line summary so the interviewer remembers your point.',
    ];

    final improved =
        'Start with a direct one-line answer to "$question". Then explain '
        'the key points in order${idealPoints.isEmpty ? '' : ': ${idealPoints.join(', ')}'}. '
        'Connect it to your own work with one concrete example and a '
        'number if you have one. Close with what you learned or what you '
        'would do next. Your current answer already has the base — '
        'reordering it this way will make it sound structured and '
        'confident.';

    return AnswerFeedback(
      score: score,
      strengths: strengths,
      gaps: gaps,
      improvedAnswer: improved,
      engine: 'offline',
    );
  }
}
