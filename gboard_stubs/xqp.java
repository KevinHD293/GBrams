import java.util.concurrent.Executor;
import java.util.concurrent.Future;

@SuppressWarnings("rawtypes")
public interface xqp extends Future {
    void b(Runnable listener, Executor executor);
}
