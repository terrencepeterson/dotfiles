get_shopify_theme_id() {
    if [[ -z "$STORE" ]]; then
        log_error "get_shopify_theme_id: STORE is not set"
        return 1
    fi

    # -r for raw output
    ID=$(shopify theme list --store "$STORE" --json --role=live | jq -r ".themes[0].id")

    if [[ -z "$ID" ]]; then
        log_error "get_shopify_theme_id: no live ID found"
        return 1
    fi

    export THEME_ID="$ID"
    # log_status "THEME_ID=$THEME_ID" don't want this ouptting to cli but for example
}
