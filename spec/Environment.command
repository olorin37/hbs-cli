#!/usr/bin/env bash
set -e
{
    env -i HBS_TEST=visible "$command_under_test" data.yaml environment.hbs
    env -i HBS_TEST=visible "$command_under_test" --env data.yaml environment.hbs
    env -i HBS_TEST=visible "$command_under_test" --env=custom data.yaml environment.hbs
} > "$output_file"
