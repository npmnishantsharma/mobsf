FROM opensecurity/mobile-security-framework-mobsf:latest

ENV PORT=8000

EXPOSE ${PORT}

CMD ["./run.sh", "0.0.0.0:${PORT}"]
