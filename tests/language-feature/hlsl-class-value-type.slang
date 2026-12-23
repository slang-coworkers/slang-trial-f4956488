// An HLSL `class` declares a value type, like an ordinary `struct`:
// instances construct from an initializer list, copies have independent
// storage, and the type can be used for parameters, returns and buffer
// elements. The test compiles the file as HLSL (`-source-language hlsl`).

//TEST:COMPARE_COMPUTE(filecheck-buffer=CHECK):-cpu -output-using-type -source-language hlsl

class Value { int x; };

//TEST_INPUT: set outputBuffer = out ubuffer(data=[0 0 0 0 0], stride=4)
//TEST_INPUT: set inputBuffer = ubuffer(data=[7], stride=4)
RWStructuredBuffer<int> outputBuffer;

StructuredBuffer<Value> inputBuffer;

int mutateAndRead(Value v)
{
    v.x = v.x + 1;
    return v.x;
}

Value makeValue(int x)
{
    Value v = { x };
    return v;
}

[numthreads(1, 1, 1)]
void computeMain()
{
    Value original = { 1 };
    Value copy = original;
    copy.x = 2;
    outputBuffer[0] = original.x;
    // CHECK: 1
    outputBuffer[1] = copy.x;
    // CHECK: 2

    Value fromFunc = makeValue(3);
    outputBuffer[2] = mutateAndRead(fromFunc);
    // CHECK: 4
    outputBuffer[3] = fromFunc.x;
    // CHECK: 3

    Value fromBuffer = inputBuffer[0];
    Value bufferCopy = fromBuffer;
    bufferCopy.x = 8;
    outputBuffer[4] = fromBuffer.x;
    // CHECK: 7
}
