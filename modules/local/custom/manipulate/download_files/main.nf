process DOWNLOAD_DATA {
    label 'process_single'

    output:
    path("bc_whitelist.txt")

    script:
    """
    # Download the whitelist file
    if [[ "${params.bc_whitelist}" == http://* || "${params.bc_whitelist}" == https://* ]]; then
        wget -O bc_whitelist.txt.gz "${params.bc_whitelist}"
    else
        cp "${params.bc_whitelist}" bc_whitelist.txt.gz
    fi

    # Unzip the whitelist file
    gunzip bc_whitelist.txt.gz
    """
}
