# Issue forms

GitHub only reads issue forms from `.github/ISSUE_TEMPLATE/`. To turn these on, copy them there and commit:

```
mkdir .github\ISSUE_TEMPLATE
copy planning\issue-templates\*.yml .github\ISSUE_TEMPLATE\
git add .github && git commit -m "chore(github): enable issue forms" && git push org main
```
