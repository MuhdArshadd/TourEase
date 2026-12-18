# TourEase live demo

The browser demo reuses the original TourEase Flutter screens, bundled artwork, and colors. The iPhone frame scales to fit the browser. Open the root page for the full demo or add `?embed=1` for the frame alone.

The app uses fixture data and browser-session state. The map uses the bundled map image and sample pins. Chat uses scripted replies. Account and business actions, review submissions, and reset requests are simulated. Use `traveler@example.test` or `business@example.test` with any nonempty demo password. Please use sample inputs.

## Build and deploy

From this folder, run `./stage.ps1` with Flutter 3.32.8 and PowerShell available. The script builds Flutter for `/app/` and stages the static website in `.vercel/output/`. Link the intended project with `vercel link`, then deploy the staged output with `vercel deploy --prebuilt --prod`.

To preview locally, serve `.vercel/output/static` from a local HTTP server and navigate to its root.
