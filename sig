<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>New Year Countdown</title>
  <style>
    body {
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      background: linear-gradient(to right, #ff6a00, #ee0979);
      font-family: 'Arial', sans-serif;
      color: white;
      text-align: center;
      flex-direction: column;
    }
    h1 {
      font-size: 3em;
      margin-bottom: 20px;
    }
    .countdown {
      font-size: 2em;
    }
    span {
      display: inline-block;
      min-width: 60px;
    }
  </style>
</head>
<body>
  <h1>Countdown to New Year 2026</h1>
  <div class="countdown">
    <span id="days">0</span> Days 
    <span id="hours">0</span> Hours 
    <span id="minutes">0</span> Minutes 
    <span id="seconds">0</span> Seconds
  </div>

  <script>
    const countdown = () => {
      const now = new Date().getTime();
      const newYear = new Date("Jan 1, 2026 00:00:00").getTime();
      const distance = newYear - now;

      const days = Math.floor(distance / (1000 * 60 * 60 * 24));
      const hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
      const minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
      const seconds = Math.floor((distance % (1000 * 60)) / 1000);

      document.getElementById("days").innerText = days;
      document.getElementById("hours").innerText = hours;
      document.getElementById("minutes").innerText = minutes;
      document.getElementById("seconds").innerText = seconds;

      if (distance < 0) {
        document.querySelector(".countdown").innerText = "Happy New Year! 🎉";
      }
    };

    setInterval(countdown, 1000);
    countdown();
  </script>
</body>
</html>
