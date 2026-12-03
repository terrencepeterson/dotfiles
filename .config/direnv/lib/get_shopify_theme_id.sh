# the shopify theme id for the live store could change so we get it dynamically
# not sure if two 'live' themes can exist at once, if they do this will break
# see ".themes[0].id" as this grabs the first live theme that gets returned
#
# the id is cached for a day per store so cd-ing in doesn't hit the api every time
# to force a refresh: rm ~/.cache/direnv/shopify-theme-id-*
get_shopify_theme_id() {
    if [[ -z "$STORE" ]]; then
        log_error "get_shopify_theme_id: STORE is not set"
        return 1
    fi

    local cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/direnv"
    local cache="$cache_dir/shopify-theme-id-$STORE"

    # the file exists, has something in it, and is under a day old.
    if [[ -s "$cache" && -z $(find "$cache" -mmin +1440) ]]; then
        export THEME_ID="$(<"$cache")"
        return 0
    fi

    # -r for raw output
    local id
    id=$(shopify theme list --store "$STORE" --json --role=live | jq -r ".themes[0].id")

    if [[ -z "$id" || "$id" == "null" ]]; then
        log_error "get_shopify_theme_id: no live id found"
        return 1
    fi

    mkdir -p "$cache_dir"
    printf '%s' "$id" > "$cache"

    export THEME_ID="$id"
    # log_status "THEME_ID=$THEME_ID" don't want this ouptting to cli but for example
}
