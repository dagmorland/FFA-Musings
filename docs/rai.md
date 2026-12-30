[*Back home*](index)

# The ROM-As-Intended Project

As an engineer and software developer, I have always been amazed (and jealous)
of the early cartridge and disc-based game releases.  As a development studio,
you had one shot to make the best game you could with the budget and time
provided. Once it shipped, that's that. Every now and then there could be one
or two (hardware) revisions released, but you can't recall or update what's
already in your customer's hands.  Likely all of the games from that era still
had glitches, but in my experience most were too arcane to reproduce naturally,
or otherwise didn't manifest noticeably in normal gameplay (kudos to the
testers back then).

Final Fantasy Adventure, as excellent as it is, is chockablock with glitches.
While I wholeheartedly appreciate the character infused by these lingering
issues, I wanted to create a version of the game that 'perfectly' reflected
Koichi Ishii-san's vision for Seiken Densetsu (the original Japanese name for
FFA).  The ROM As Intended (RAI) Project is thus a collection of glitch fixes
and curated improvements as part of an ongoing project to create a baseline ROM
patch for FFA. By design, there will be no creative additions outside of what
was expected to be the original director's intent. This patch includes two
parts:

1. **RAI-AR (at release)**: strictly focused on bug fixes that try to meet the
director's intended feature set on release. This includes things like warp
fixes, trigger tile glitches, and flaky PRNG.  
2. **RAI-AD (at design)**: a set
of curated feature enhancements that try to capture the director's intent with
the game at the design review stage. This includes things like making the
follower leap with the player with chain pulls, removing the artificial gold
cap of 65535, and fixing the player/tile collision approach to be more logical.
The goal is not to make creative improvements, but rather finish the feature
list that was with little doubt 'intended' before the team ran out of time.
This patch sits on top of RAI-AR.

Let me acknowledge the elephant in the room: we don't know for sure what
Ishii-san's intent was over 30 years ago. That said, there are often context
clues within the code that make it clear whether a behavior was intended or
not. This is similar to determining "read-as-intended" for Dungeons & Dragons
rules, or even interpreting or translating ancient texts. As such, the RAI-AR
set of bug fixes aim to be rather indisputably "as intended".  The RAI-AD
curated feature enhancements are much less certain, and therefore are released
as a separate patch. The RAI project will likely never end. Glitches will
continue to be discovered as long as developers, speed runners, and casual
gamers continue to enjoy the game. 

# Development

This project uses a formalized process for making changes. Every update to
either RAI branch requires a pull request with certain details filled out,
including a matching linked Github Issue and thorough documentation on these
Github Pages site. Refer to the Github Readme in the
[RAI-AR](https://github.com/dagmorland/FFA-Musings/tree/raiar) and the
[RAI-AD](https://github.com/dagmorland/FFA-Musings/tree/raiad) branches for
details.

# Releases

I'm not there yet, but there will be releases posted through Github directly
and also to romhacking.net. I'll provide links once they are available.

**RAI Project patches require existing official ROM files. Support
Square!**

# RAI At Release Fixes

All fixes will be documented directly in the [Glitch Encyclopedia](glitch)

# RAI At Design Feature Enhancements

<fieldset markdown="1" style="border: 1px solid #cccccc; border-radius: 6px; padding: 15px; background: transparent; margin-bottom: 20px;">
<legend style="padding: 0 8px; font-weight: bold; font-size: 1.25em; color: #cccccc;">Follower Follows the Player After a Chain Pull</legend>

#### Synopsis

If a player uses a chain weapon to pull himself across a gap to a post, then
the follower can visually look left behind. Miraculously, the follower is back
with the player on the next screen. This enhancement makes it so followers
jump the gap with the player on chain pulls.

#### RAI Status

Issue: [Follower Needs to Follow the Player After a Chain Pull](https://github.com/dagmorland/FFA-Musings/issues/40)<br>
Release Version: TBD

#### Example

Chain pull with a follower before the fix.<br>
![Chain Pull Before](img/issue40_before.gif)

Chain pull with a follower after the fix.<br>
![Chain Pull After](img/issue40_after.gif)

</fieldset>

<fieldset markdown="1" style="border: 1px solid #cccccc; border-radius: 6px; padding: 15px; background: transparent; margin-bottom: 20px;">
<legend style="padding: 0 8px; font-weight: bold; font-size: 1.25em; color: #cccccc;">Pseudo Random Number Generator Provides a Good Uniform Random Sequence</legend>

#### Synopsis

The original pseudo random number generator (PRNG) uses two variables to index into a set of 256 uniformly random values. The two indices
pull their respective indexed values from the matrix, add them together, and return the result. A RAI-AR fix corrects a glitch in this
original algorithm to make sure coverage is truly uniform, but several problems with the original PRNG remained. As originally designed,
the PRNG had significant correlation between subsequent random draws. This means that certain values are unlikely (or impossible) to
be drawn after other values. The distribution of values was also *too* perfect, which failed statistical goodness-of-fit tests across
any window of 256 draws.

The effects of this fixed PRNG sequence can be seen in the 'random' enemy spawn positions. Below are two plots showing the distribution
of enemy spawn positions in both an 'open' room (no blocked tiles) and an example 'congested' room (lots of blocked tiles). Clearly certain
spawn locations are more prominent than others with the original PRNG.
![Spawn Placement Distribution (Open)](img/issue61_spawn_open.webp)
![Spawn Placement Distribution (Congested)](img/issue61_spawn_congested.webp)

As the intent at design was clearly to have a proper uniform random sequence generator, I designed a new PRNG system using a Linear
Congruential Generator. This has better statistical accuracy than many existing gbz80 PRNG systems; for details, check out the comments
in the intentionally separated [assembly file](https://github.com/dagmorland/FFA-Musings/blob/raiad/src/code/rand_ffa.asm). Feel free to use this on other projects!

#### RAI Status

Issue: [PRNG System Needs to Provide a Good Uniform Random Sequence](https://github.com/dagmorland/FFA-Musings/issues/61)<br>
Release Version: TBD

#### Example

Sample Lag Correlation in RAI-AR (and original)<br>
![Sample Lag Correlation Before](img/issue61_before.png)

Sample Lag Correlation in RAI-AD<br>
![Sample Lag Correlation After](img/issue61_after.png)

Sample Lag Correlation in RAI-AD (Zoomed In)<br>
![Sample Lag Correlation Zoomed After](img/issue61_after_zoom.png)

Chi-Squared Goodness-of-Fit Test P-Values in RAI-AD (original/RAI-AR versions had pegged p-values at 1)<br>
![Goodness-of-Fit P-Values in RAI-AD](img/issue61_pvalues.png)

</fieldset>

<fieldset markdown="1" style="border: 1px solid #cccccc; border-radius: 6px; padding: 15px; background: transparent; margin-bottom: 20px;">
<legend style="padding: 0 8px; font-weight: bold; font-size: 1.25em; color: #cccccc;">Enemy Spawn Placement Takes Constant Time</legend>

#### Synopsis

When trying to determine where to spawn a randomly placed NPC, the game originally would draw a couple random numbers for the position, see
if it worked on the map, and either proceed with the positions on success or redraw two more random numbers on failure. While this is a valid
approach, it causes a couple issues in cramped rooms: (i) it can take thousands of draws to find a pair that works, leading to multi-frame lag
when entering or loading a new room; (ii) loading from a save often leads to the same enemy layout due to this 'redraw' approach.

The problem is especially apparent in the mountain pass by Lorim. In the picture below, if the hero saves and reloads at this location, there
can be up to two full seconds of lag as the game desperately tries to find a location for the molebear. Based on the spawn rules on placement
near edges and proximity to the hero, there is only one possible location for the molebear to spawn (as shown). Ironically, the molebear is
actually stuck there. If this one spot did not exist, the game would never load and the save would be bricked.

Improving this mechanic took a lot of work and code, which is why I expect this wasn't done at the time. My new code builds an array of possible
spawn locations every time a room is loaded. Then it draws one random number that is used to index into that array and choose a spawn location.
This method takes a little longer than the original method on 'open' rooms, but it keeps the whole process under one frame. In 'congested' rooms,
this method can be dramatically faster than the original and avoids the potential for the soft lock described above. Some example timings are
shown below.
![Spawn Timing Distribution (Open)](img/issue65_spawn_timings_open.webp)
![Spawn Timing Distribution (Congested)](img/issue65_spawn_timings_congested.webp)

#### RAI Status

Issue: [Enemy Placement on Room Load Should Take Constant Time](https://github.com/dagmorland/FFA-Musings/issues/65)<br>
Release Version: TBD

#### Example

Loading a game in a congested spawn point before fix<br>
![Spawning Molebear Before Fix](img/issue65_before.png)

Loading a game in a congested spawn point after fix<br>
![Spawning Molebear After Fix](img/issue65_after.png)

</fieldset>
![Under Construction](img/coffee_break.gif)
