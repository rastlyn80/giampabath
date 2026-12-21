# Il bagno di Giampa

Un piccolo gioco casual per browser. Giacomo il paparazzo entra di nascosto in bagno per fotografare Giampa: toccalo per tirargli saponette, paperelle e spugne prima che metta a fuoco. Ferma Fabio prima che lanci il mazzo e Marco prima che trovi il cane. Quando lo Shih-Tzu spunta dalla vasca, toccalo: abbaia, fa scappare tutti e ti restituisce un cuore.

The whole game is `index.html`: open it in any browser (desktop or phone).

## Online leaderboard (optional, free)

Without setup, the leaderboard is kept on each device only. To share it between friends:

1. Create a free account and project at https://supabase.com.
2. In the project, open **SQL Editor → New query**, paste the contents of `supabase.sql`, and press **Run**.
3. Open **Project Settings → API** (or **Connect**) and copy the **Project URL** and the **publishable / anon key**.
4. Paste both into the `LEADERBOARD` block near the top of the script in `index.html`.

The publishable key is meant to be public. The table's rules only let players read scores and add new ones, not edit or delete them. To remove a score, use the Table Editor in Supabase.

## Free hosting

Any static host works, because the game is a single HTML file:

- **GitHub Pages**: merge into `main`, then in the repository go to **Settings → Pages**, pick the `main` branch and `/ (root)`. The game appears at `https://<user>.github.io/giampabath/`. On a free GitHub plan the repository must be public.
- **Netlify** or **Cloudflare Pages**: sign up for free and either connect this repository or drag the folder containing `index.html` onto the dashboard.
