package com.bramsgboard.smart;

public final class SmartNativeBridge {
    public static final long PACK_TOTAL_LEN = 2228234L;
    public static final long OFF_MAIN_VI = 0L;
    public static final long LEN_MAIN_VI = 936054L;
    public static final long OFF_PREFIX_VI = 950272L;
    public static final long LEN_PREFIX_VI = 132823L;
    public static final long OFF_PREFIX_IDX_VI = 1097728L;
    public static final long LEN_PREFIX_IDX_VI = 2820L;
    public static final long OFF_BASE_TRIE_VI = 1114112L;
    public static final long LEN_BASE_TRIE_VI = 13417L;
    public static final long OFF_BASE_CHAR_VI = 1130496L;
    public static final long LEN_BASE_CHAR_VI = 11255L;
    public static final long OFF_ADDITIONAL_EN = 1146880L;
    public static final long LEN_ADDITIONAL_EN = 1061819L;
    public static final long OFF_BLACKLIST_TXT = 2211840L;
    public static final long LEN_BLACKLIST_TXT = 2700L;
    public static final long OFF_WHITELIST_TXT = 2228224L;
    public static final long LEN_WHITELIST_TXT = 10L;

    private SmartNativeBridge() {}

    public static boolean ensureLoaded(int[] flatBlacklist, int[] blLengths, int blCount, String userBlacklistPath, int[] flatWhitelist, int[] wlLengths, int wlCount) { return false; }
    public static void configureVietEngine(int methodId, boolean markAnywhere, boolean modernStyle, boolean spellCheckOn, boolean autoRecover, boolean enhancedTelex, boolean quickPrefix, boolean quickSuffix) {}
    public static void vietReset() {}
    public static int vietProcess(int codePoint) { return 0; }
    public static void vietPass(int codePoint) {}
    public static int vietBackspace() { return 0; }
    public static String vietGetProcessedString() { return ""; }
    public static boolean vietDidRestoreKeyStrokes() { return false; }
    public static long openViMainDict(String packPath) { return 0L; }
    public static long openSubDict(String packPath, long offset, long length) { return 0L; }
    public static long openUpdatableDict(String filePath, long length) { return 0L; }
    public static long createMemoryHistoryDict(String dictName, String localeStr, long nowEpochSec) { return 0L; }
    public static int getFormatVersion(long dictPtr) { return 0; }
    public static boolean isCorrupted(long dictPtr) { return false; }
    public static boolean needsGc(long dictPtr, boolean mindsBlock) { return false; }
    public static boolean flushDict(long dictPtr, String filePath, boolean withGc) { return false; }
    public static void closeDict(long dictPtr) {}
    public static long openSession(String localeStr, long dictPtr, long dictSize) { return 0L; }
    public static void closeSession(long sessionPtr) {}
    public static long createProximity(String localeStr, int kbW, int kbH, int gridW, int gridH, int commonW, int commonH, int[] gridChars, int keyCount, int[] keyX, int[] keyY, int[] keyW, int[] keyH, int[] keyCodes) { return 0L; }
    public static void releaseProximity(long proxPtr) {}
    public static int correctKeyTouch(long proxPtr, int x, int y, int codePoint, int[] rawCodes, int rawLen, long mainDictPtr) { return codePoint; }
    public static int getProbability(long dictPtr, int[] wordCodes) { return -1; }
    public static float calcNormalizedScore(int[] before, int[] after, int score) { return 0f; }
    public static void querySuggestions(long dictPtr, long mainDictPtr, long proxPtr, long sessionPtr, int[] xCoords, int[] yCoords, int[] times, int[] pointerIds, int[] inputCodes, int inputSize, int[] suggestOptions, int[][] prevWords, boolean[] isBos, int[] outCount, int[] outCodePoints, int[] outScores, int[] outSpaceIdx, int[] outTypes, int[] outAutoCommitConf, int[] outWordsInPrefix, int[] outLmVsSpatial, float[] inOutLangWeight, boolean useProximity, int dictSourceType, boolean boostExact, int[] outFromType, boolean[] outIsApron, long deadlineMs) {}
    public static boolean addUnigram(long historyPtr, int[] wordCodes, int probability, int timestampSec) { return false; }
    public static boolean removeUnigram(long historyPtr, int[] wordCodes) { return false; }
    public static int nextHistoryWord(long dictPtr, int token, int[] outCodePoints, boolean[] outIsBos) { return 0; }
    public static void getWordProperty(long dictPtr, int[] wordCodes, boolean isBos, int[] outCodePoints, boolean[] outFlags, int[] outProbAndHist, java.util.ArrayList<int[]> outBigramTargets, java.util.ArrayList<int[]> outBigramAttrs, java.util.ArrayList<int[]> outShortcutTargets, java.util.ArrayList<Integer> outShortcutProbs) {}
    public static boolean addNgrams(long historyPtr, long sessionPtr, long[] mainDictPtrs, int[][] wordSeqCodes, int maxNgram, int timestampSec) { return false; }
    public static long createAutoCorr(long sessionPtr, int[] xCoords, int[] yCoords, int[] times, int[] pointerIds, int[] rawCodes, int rawLen, int[] composedCodes, int thresholdMode, int viMethodId, int enhancedTelex, int modernStyle, int viSpellCheck, int quickPrefix, int quickSuffix, int[] suggestOptions, int[][] prevWords, int[] outCodes, float[] inOutLangWeight) { return 0L; }
    public static boolean startAppendableCorr(long autoCorrPtr, long mainDictPtr, long proxPtr) { return false; }
    public static void appendCorrInput(long autoCorrPtr, long proxPtr, long mainDictPtr, int x, int y, int rawCode) {}
    public static boolean wordExistsInAnyDict(long autoCorrPtr, long mainPtr, long addEnPtr, long histPtr, long baseCharViPtr, int[] composedCodes, int composedLen) { return false; }
    public static boolean getAppendableCorrResult(long mainPtr, long autoCorrPtr, int[] composedCodes, int composedLen, int[] bsHistory, boolean hasBsHistory, int[] outCodes, int[] outScores, float[] inOutLangWeight, int[] outCount, int[] outSpecialFlags, boolean disableSpecial) { return false; }
    public static void destroyAutoCorr(long autoCorrPtr) {}
    public static void addUserBlackWord(int[] codes, int len) {}
    public static void flushUserBlacklist(String userBlacklistPath) {}
    public static void reinitBlacklist(int[] flatBlacklist, int[] blLengths, int blCount, String userBlacklistPath) {}
}
