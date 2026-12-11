;; Custom keymappings.

(import-macros {: keymaps} :macros)

(keymaps ;; Resize on Alt+Shift with the Colemak m/n/e/i directions (herdr and
         ;; tmux hold plain Alt+m/n/e/i for pane focus)
         [:n :<m-E> :<c-w>+ {}] [:n :<m-N> :<c-w>- {}] [:n :<m-M> :<c-w>5< {}]
         [:n :<m-I> :<c-w>5> {}] ;; Stay in indent mode
         [:v "<" :<gv {}] [:v ">" :>gv {}] ;; Move text up and down
         [:x :<c-n> ":move '>+1<CR>gv-gv" {}] [:x :<c-e> ":move '<-2<CR>gv-gv" {}]
         [:v :p "\"_dP" {}] ;; Splits
         [:n :<m-s> :<cmd>split<CR> {}] [:n :<m-t> :<cmd>vsplit<CR> {}]
         ;; Buf navigation
         [:n :<c-n> :<cmd>bprev<CR> {}] [:n :<c-e> :<cmd>bnext<CR> {}]
         ;; Jump half a page and centralize the view
         [:n :<c-d> :<c-d>zz {}] [:n :<c-u> :<c-u>zz {}]
         ;; Remove highlighted search
         [:n :<m-h> :<cmd>nohlsearch<CR> {}] ;; Jump to eol in insert mode
         [:i :<c-e> :<c-o>$ {}] ;; Force refresh
         [:n :mj "<cmd>:e<CR>" {:desc :Refresh}])
