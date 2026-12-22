# Release and adoption

## Release gate
- [ ] Review exact candidate commit and offline CI run.
- [ ] Verify relevant Oracle versions in authorized nonproduction; record actual versions and limitations. Never run SQL in production solely to claim testing.
- [ ] Review credential exposure, safety, privileges and source licensing. Resolve blocking defects and document remaining limitations.
- [ ] Confirm license, changelog and maintainer approval; tag only reviewed commit. Use v0.1.0-rc.1 as preview candidate when live testing is absent; reserve v1.0.0 for accepted stable scope.

[GitHub release guide](https://docs.github.com/en/repositories/releasing-projects-on-github/managing-releases-in-a-repository).

## Community adoption plan
Publish a synthetic Data Guard freshness walkthrough after release, invite corrections and volunteers to test authorized labs. Use issue and PR templates; reproduce reports, credit real contributions, track releases, contributors, issues and PRs monthly. Stars/forks are not deployment evidence. Share only with maintainer approval in relevant DBA communities or LinkedIn; no paid stars, spam, fabricated usage, or affiliation claims. No publication or outreach yet.
