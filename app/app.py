def handler(event, context):
    return {
        "statusCode": 200,
        "headers": {"Content-Type": "text/html"},
        "body": """
        <h1 style="font-size:40px;">Hello World from CI/CD</h1>
        <h1 style="font-size:40px;">Welcome</h1>
        """
    }

if __name__ == "__main__":
    print(handler({}, None)["body"])
