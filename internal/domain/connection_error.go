package domain

// ConnectionStageError identifies the phase in which a connection stopped.
// It wraps the original error so callers can still use errors.Is and errors.As.
// Stage labels are fixed strings, never credentials or packet contents.
type ConnectionStageError struct {
	Stage string
	Err   error
}

func (e *ConnectionStageError) Error() string {
	return e.Stage + ": " + e.Err.Error()
}

func (e *ConnectionStageError) Unwrap() error {
	return e.Err
}
