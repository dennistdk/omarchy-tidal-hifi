/* Omarchy theme for TIDAL Hi-Fi (https://github.com/Mastermindzh/tidal-hifi).
   Built by dev/build-template from tidal-hifi's Tokyo Night theme, with its
   colors replaced by Omarchy palette tokens, plus the additions in
   dev/omarchy-additions.css that retint Tidal's own colors for light themes.
   Tokyo Night theme: Copyright (c) 2019 Rick van Lieshout (Mastermindzh),
   MIT License; see LICENSE. */

html {
  --sidebar-background: {{ mix background foreground 4% }};
  --sidebar-hover-background: {{ mix background foreground 18% }};
  --sidebar-menu-top-text: {{ mix background foreground 55% }};
  --sidebar-menu-playlist-text: {{ mix background foreground 55% }};
  --search-background: {{ mix background foreground 4% }};
  --main-background: {{ background }};
  --main-navigation-control-background: {{ mix background foreground 4% }};
  --main-feed-button-background: {{ mix background foreground 4% }};
  --player-control-background: {{ mix background foreground 8% }};
  --player-control-active-button: {{ accent }};
  --player-progress-bar: {{ accent }};
  --indicator-hifi-background: {{ green }};
  --indicator-hifi-span: {{ mix background foreground 4% }};
  --player-control-favorite: {{ red }};
  --search-dialog-background: {{ mix background foreground 8% }};
  --right-queue-background: {{ mix background foreground 4% }};
  --market-divider-fill-color: transparent;
  --market-header-divider-color: transparent;
  --market-core-divider-10-color: transparent;
  --market-core-divider-20-color: transparent;
  --market-row-normal-state-separator-color: transparent;
  --market-row-hover-state-separator-color: transparent;
  --market-row-hover-state-bg-color: transparent;
  --market-row-normal-state-bg-color: transparent;
}

#sidebar {
  background-color: {{ mix background foreground 4% }};
}

[class*=_sidebarWrapper_] {
  background-color: {{ mix background foreground 4% }};
}

#sidebar [class*=_header_] {
  background-color: {{ mix background foreground 4% }};
}

[class*=_navigationItem_] {
  color: {{ mix background foreground 55% }};
  transition: background-color 0.15s ease, color 0.15s ease;
}
[class*=_navigationItem_]:hover {
  background-color: {{ mix background foreground 18% }};
  color: {{ foreground }};
}
[class*=_navigationItem_][data-status=active], [class*=_navigationItem_][aria-current=page] {
  color: {{ foreground }};
}

[class*=_contentItem_] {
  color: {{ mix background foreground 55% }};
  transition: background-color 0.15s ease;
}
[class*=_contentItem_]:hover {
  background-color: {{ mix background foreground 18% }};
  color: {{ mix background foreground 80% }};
}
[class*=_contentItem_][data-status=active] {
  color: {{ accent }};
}

[class*=_collectionWrapper_] {
  border-color: {{ mix background foreground 10% }};
}

[class*=_fixedNavigation_] {
  border-color: {{ mix background foreground 10% }};
}

#sidebar ::-webkit-scrollbar {
  width: 6px;
}

#sidebar ::-webkit-scrollbar-thumb {
  background-color: {{ mix background foreground 18% }};
  border-radius: 3px;
}

#sidebar ::-webkit-scrollbar-track {
  background-color: transparent;
}

[class*=_actionButton_] {
  color: {{ mix background foreground 55% }};
}
[class*=_actionButton_]:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}

#mainHeader {
  background-color: {{ mix background foreground 4% }};
}

[data-test=header] {
  background-color: {{ mix background foreground 4% }};
}

[data-test=navigation-arrows] button {
  color: {{ mix background foreground 55% }};
  background-color: {{ mix background foreground 4% }};
  border-color: {{ mix background foreground 10% }};
}
[data-test=navigation-arrows] button:hover {
  background-color: {{ mix background foreground 18% }};
  color: {{ foreground }};
}
[data-test=navigation-arrows] button:disabled {
  color: {{ mix background foreground 14% }};
}

[class*=_logo_][href="/"] {
  color: {{ foreground }};
}

[class*=_buttonContainer_] button {
  color: {{ mix background foreground 55% }};
}
[class*=_buttonContainer_] button:hover {
  color: {{ foreground }};
}

[class*=_searchField_][class*=_searchField_] {
  background-color: {{ mix background foreground 4% }};
  color: {{ foreground }};
  border-color: transparent;
  border-radius: 8px;
}
[class*=_searchField_][class*=_searchField_]::placeholder {
  color: {{ mix background foreground 55% }};
}
[class*=_searchField_][class*=_searchField_]:focus {
  border-color: {{ mix background foreground 14% }};
  background-color: {{ mix background foreground 8% }};
}

input[class*=_searchField_] {
  background-color: {{ mix background foreground 4% }};
  color: {{ foreground }};
  border-color: transparent;
  border-radius: 8px;
}
input[class*=_searchField_]::placeholder {
  color: {{ mix background foreground 55% }};
}
input[class*=_searchField_]:focus {
  border-color: {{ mix background foreground 14% }};
  background-color: {{ mix background foreground 8% }};
}

[class*=_searchFieldWithPopover_] [class*=_container_] {
  background-color: {{ mix background foreground 4% }};
  border-color: transparent;
  border-radius: 8px;
}
[class*=_searchFieldWithPopover_] [class*=_container_]:focus-within {
  border-color: {{ mix background foreground 14% }};
  background-color: {{ mix background foreground 8% }};
}

[class*=_searchFieldFilter_] {
  background-color: {{ mix background foreground 8% }};
  color: {{ foreground }};
  border-color: {{ mix background foreground 14% }};
}

#main {
  background-color: {{ background }};
}

[class*=_mainContainer_] {
  background-color: {{ background }};
}

[class*=_containerRow_] {
  background-color: {{ background }};
}
[class*=_containerRow_]:hover {
  background-color: {{ background }} !important;
}

.mainContent {
  color: {{ foreground }};
}

[class*=_headerContainer_] {
  background-color: {{ background }};
}

[class*=_dataContainer_] {
  background-color: {{ background }};
}

[class*=_detailContainer_] {
  background-color: {{ background }};
}

[class*=_actionContainer_] button:hover {
  background-color: {{ mix background foreground 18% }};
  color: {{ foreground }};
}

[id^=footerPlayer] {
  background-color: {{ mix background foreground 4% }};
}

[class*=_footerPlayerWrapper_] {
  background-color: {{ mix background foreground 4% }};
}

[class*=_controlWrapper_] {
  background-color: {{ mix background foreground 8% }};
}

[class*=_mediaControlButtons_] button {
  color: {{ mix background foreground 55% }};
}
[class*=_mediaControlButtons_] button:hover {
  color: {{ foreground }};
}
[class*=_mediaControlButtons_] button[data-status=playing], [class*=_mediaControlButtons_] button[aria-pressed=true] {
  color: {{ accent }};
}

[class*=_progressBar_] [class*=_progressBarFill_] {
  background-color: {{ accent }};
}

[class*=_volume_] {
  color: {{ mix background foreground 55% }};
}
[class*=_volume_]:hover {
  color: {{ foreground }};
}

[class*=_trackListWrapper_] {
  background-color: {{ background }};
}

[class*=_tracklistHeaderContainer_] {
  background-color: {{ background }};
}

[class*=_trackRow_] {
  color: {{ mix background foreground 80% }};
}
[class*=_trackRow_]:hover {
  background-color: {{ mix background foreground 18% }};
  color: {{ foreground }};
}
[class*=_trackRow_][data-status=playing] {
  color: {{ accent }};
  background-color: {{ selection_background }};
}

[class*=_mediaPlayerControls_] button {
  color: {{ mix background foreground 55% }};
}
[class*=_mediaPlayerControls_] button:hover {
  color: {{ foreground }};
}
[class*=_mediaPlayerControls_] button[data-status=playing] {
  color: {{ accent }};
}

[class*=_favoriteButton_] {
  color: {{ mix background foreground 55% }};
}
[class*=_favoriteButton_]:hover {
  color: {{ red }};
}
[class*=_favoriteButton_][data-favorite=true] {
  color: {{ red }};
}

[class*=_feedModule_] {
  background-color: {{ background }};
}
[class*=_feedModule_]:hover {
  background-color: {{ background }} !important;
}

[class*=_cardContainer_] {
  background-color: {{ background }};
  transition: background-color 0.15s ease;
}
[class*=_cardContainer_]:hover {
  background-color: {{ mix background foreground 8% }};
}

[class*=_feedTitle_] {
  color: {{ foreground }};
}

[class*=_subtitle_] {
  color: {{ mix background foreground 55% }};
}

[class*=_container_][class*=_header_] {
  background-color: {{ background }};
}

[class*=_sectionHeader_] {
  background-color: {{ background }} !important;
}

#main [class*=_header_] {
  background-color: transparent;
}

[class*=_header_] [class*=_marketText_] {
  color: {{ foreground }};
}

[class*=_headerColumn_] {
  color: {{ mix background foreground 55% }};
}

[class*=_overline_] {
  color: {{ mix background foreground 55% }};
}

[class*=_feedItem_],
[class*=_feedCard_] {
  background-color: {{ mix background foreground 8% }};
  border-color: {{ mix background foreground 10% }};
}

[class*=_textContainer_] {
  color: {{ foreground }};
}

[class*=_filter_] {
  color: {{ mix background foreground 55% }};
}

a {
  color: {{ cyan }};
}
a:hover {
  color: {{ blue }};
}

::selection {
  background-color: {{ selection_background }};
  color: {{ foreground }};
}

[class*=_queueWrapper_] {
  background-color: {{ mix background foreground 8% }};
}

[class*=_modal_],
[class*=_dialog_] {
  background-color: {{ mix background foreground 8% }};
  color: {{ foreground }};
}

[class*=_contextMenuWrapper_] {
  background-color: {{ mix background foreground 8% }};
  border-color: {{ mix background foreground 14% }};
}

[class*=_contextMenuItem_] {
  color: {{ mix background foreground 80% }};
}
[class*=_contextMenuItem_]:hover {
  background-color: {{ mix background foreground 18% }};
  color: {{ foreground }};
}

#footerPlayer,
[data-test=footer-player] {
  background-color: {{ mix background foreground 4% }};
  border-top: 1px solid {{ mix background foreground 10% }};
}

#footerPlayer [class*=_leftColumn_] {
  color: {{ foreground }};
}
#footerPlayer [class*=_leftColumn_] a {
  color: {{ foreground }};
}
#footerPlayer [class*=_leftColumn_] a:hover {
  color: {{ blue }};
}

[data-test=footer-track-title] a {
  color: {{ foreground }};
}
[data-test=footer-track-title] a:hover {
  color: {{ blue }};
}

#footerPlayer [class*=_descriptionText_] a {
  color: {{ mix background foreground 80% }};
}
#footerPlayer [class*=_descriptionText_] a:hover {
  color: {{ blue }};
}

#playbackControlBar button,
[data-test=play-controls] button {
  color: {{ mix background foreground 55% }};
  transition: color 0.15s ease;
}
#playbackControlBar button:hover,
[data-test=play-controls] button:hover {
  color: {{ foreground }};
}
#playbackControlBar button.withBackground[aria-checked=true],
[data-test=play-controls] button.withBackground[aria-checked=true] {
  background-color: {{ mix background foreground 8% }};
}
#playbackControlBar button.withBackground[aria-checked=true] path,
[data-test=play-controls] button.withBackground[aria-checked=true] path {
  fill: {{ accent }};
}

[class*=_playbackButton_] button {
  color: {{ foreground }};
}

#progressBar,
[data-test=progress-bar] {
  color: {{ accent }};
}

[class*=_progressBarWrapper_] {
  color: {{ accent }};
}

[class*=_indicator_][class*=_fillingBlock_] {
  background-color: {{ accent }};
}

[data-test=footer-favorite-button][aria-checked=true] svg,
[data-test=now-playing-favorite-button][aria-checked=true] svg {
  color: {{ red }};
}

[data-test=now-playing],
#nowPlaying,
[class*=_nowPlayingContainer_] {
  background-color: {{ background }} !important;
  background-image: none !important;
  color: {{ foreground }};
}

[class*=_innerContainer_] {
  background-color: transparent;
}

#nowPlayingHeader,
[data-test=header-container] {
  background-color: transparent;
}

[class*=_playingFrom_] {
  color: {{ mix background foreground 55% }};
}
[class*=_playingFrom_] a {
  color: {{ cyan }};
}
[class*=_playingFrom_] a:hover {
  color: {{ blue }};
}

[class*=_baseButton_][data-test=close-now-playing],
[class*=_baseButton_][data-test=request-fullscreen],
[class*=_closeButton_] {
  color: {{ mix background foreground 55% }};
  background-color: transparent;
}
[class*=_baseButton_][data-test=close-now-playing]:hover,
[class*=_baseButton_][data-test=request-fullscreen]:hover,
[class*=_closeButton_]:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}
[class*=_baseButton_][data-test=close-now-playing] span,
[class*=_baseButton_][data-test=request-fullscreen] span,
[class*=_closeButton_] span {
  color: {{ mix background foreground 80% }};
}

[class*=_leftColumn_][class*=_albumMediaQueries_],
[class*=_leftColumn_] {
  color: {{ foreground }};
}

.overlay[class*=_albumImageOverlay_],
[class*=_albumImageOverlay_] {
  color: {{ foreground }};
  background-color: rgba(0, 0, 0, 0.5);
}

[class*=_infoWrapper_] {
  background-color: transparent;
}

[data-test=now-playing-track-title] {
  color: {{ foreground }};
}

[class*=_artistNameColor_] {
  color: {{ mix background foreground 80% }};
}
[class*=_artistNameColor_]:hover {
  color: {{ blue }};
}

[class*=_subTitleText_] {
  color: {{ mix background foreground 80% }};
}
[class*=_subTitleText_] a {
  color: {{ mix background foreground 80% }};
}
[class*=_subTitleText_] a:hover {
  color: {{ blue }};
}

[class*=_buttonsContainer_] [data-test=now-playing-favorite-button],
[class*=_buttonsContainer_] [data-test=now-playing-context-menu] {
  color: {{ mix background foreground 55% }};
}
[class*=_buttonsContainer_] [data-test=now-playing-favorite-button]:hover,
[class*=_buttonsContainer_] [data-test=now-playing-context-menu]:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}

[class*=_tabs_][class*=_tabItems_] {
  background-color: transparent;
  border-color: {{ mix background foreground 14% }};
}

[class*=_tabItem_] {
  color: {{ mix background foreground 55% }};
  background-color: transparent;
  transition: color 0.15s ease, background-color 0.15s ease;
}
[class*=_tabItem_]:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}
[class*=_tabItem_] span,
[class*=_tabItem_] [data-wave-color] {
  color: inherit !important;
}
[class*=_tabItem_] svg {
  color: inherit;
}

[class*=_tabItem_][class*=_activeTab_] {
  color: {{ foreground }};
}

[class*=_tabPanelStyles_] {
  background-color: transparent;
  color: {{ foreground }};
}

[class*=_playQueueTab_] {
  background-color: transparent;
}

[class*=_playQueueItemsContainer_],
[data-test=nowplaying-playqueue] {
  background-color: transparent;
}

[class*=_stickyHeader_] {
  background-color: {{ background }};
  color: {{ foreground }};
}

[class*=_groupTitle_] {
  color: {{ foreground }};
  background-color: transparent;
}
[class*=_groupTitle_] a {
  color: {{ cyan }};
}
[class*=_groupTitle_] a:hover {
  color: {{ blue }};
}

[class*=_clearButton_] {
  color: {{ mix background foreground 55% }};
}
[class*=_clearButton_]:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}

[data-test=playqueue-item] {
  color: {{ mix background foreground 80% }};
  background-color: transparent;
}
[data-test=playqueue-item]:hover {
  background-color: {{ mix background foreground 18% }};
}

[class*=_containerPriorityHistory_] {
  opacity: 0.6;
}
[class*=_containerPriorityHistory_]:hover {
  opacity: 1;
}

[class*=_titleLink_] {
  color: {{ foreground }};
}
[class*=_titleLink_]:hover {
  color: {{ blue }};
}

[class*=_textHigh_] {
  color: {{ accent }};
}

[class*=_nowPlayingIconContainer_] {
  color: {{ accent }};
}

[class*=_iconHigh_] {
  color: {{ accent }};
}

[class*=_artistText_] {
  color: {{ mix background foreground 55% }};
}
[class*=_artistText_] a {
  color: {{ mix background foreground 55% }};
}
[class*=_artistText_] a:hover {
  color: {{ blue }};
}

[class*=_titleArtistGroup_] {
  color: {{ foreground }};
}

[class*=_actions_] button {
  color: {{ mix background foreground 55% }};
}
[class*=_actions_] button:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}

[class*=_removeButton_] {
  color: {{ mix background foreground 55% }};
}
[class*=_removeButton_]:hover {
  color: {{ red }};
  background-color: {{ mix background foreground 18% }};
}

[class*=_nowPlayingCell_] {
  background-color: transparent;
}

[class*=_bottomGradient_] {
  background: linear-gradient(transparent, {{ background }});
}

[class*=_dropContainer_] {
  background-color: transparent;
}

[class*=_suggestionsTab_] {
  background-color: transparent;
  color: {{ foreground }};
}

[class*=_creditsTab_] {
  background-color: transparent;
  color: {{ foreground }};
}
[class*=_creditsTab_] [class*=_divider_] {
  background-color: {{ mix background foreground 10% }} !important;
}

[data-test=mp-toggle-now-playing],
[class*=_toggleButton_] {
  color: {{ mix background foreground 55% }};
}
[data-test=mp-toggle-now-playing]:hover,
[class*=_toggleButton_]:hover {
  color: {{ foreground }};
}

[class*=_nowPlayingVisible_] {
  background-color: inherit;
}

[class*=_toggleArrowIcon_] {
  color: inherit;
}

[class*=_nowPlayingButton_] {
  color: {{ mix background foreground 55% }};
}
[class*=_nowPlayingButton_]:hover {
  color: {{ foreground }};
}

[data-test=playqueue-scroll]::-webkit-scrollbar {
  width: 6px;
}
[data-test=playqueue-scroll]::-webkit-scrollbar-thumb {
  background-color: {{ mix background foreground 18% }};
  border-radius: 3px;
}
[data-test=playqueue-scroll]::-webkit-scrollbar-track {
  background-color: transparent;
}

.os-theme-tidal .os-scrollbar-handle {
  background-color: {{ mix background foreground 18% }};
  border-radius: 3px;
}
.os-theme-tidal .os-scrollbar-track {
  background-color: transparent;
}

.settings-window {
  --black: {{ background }};
  --black-lighter: {{ mix background foreground 4% }};
  --black-lightest: {{ mix background foreground 8% }};
  --grey-darkest: {{ mix background foreground 10% }};
  --grey-darker: {{ mix background foreground 18% }};
  --grey: {{ mix background foreground 55% }};
  --white: {{ foreground }};
  --tidal-blue: {{ cyan }};
  --tidal-red: {{ red }};
  color: {{ foreground }};
  background: {{ background }};
  overflow: hidden;
}

.settings-window__wrapper {
  background: {{ background }};
  box-shadow: inset 0 0 2px 0 {{ mix background foreground 4% }};
}

.settings-window__close-button:hover {
  background: {{ mix background foreground 8% }};
}

.tabs__trigger + label {
  color: {{ mix background foreground 55% }};
}
.tabs__trigger + label:hover {
  color: {{ foreground }};
}

.tabs__trigger:checked + label {
  color: {{ accent }};
}

.tabs__separator {
  border-color: {{ mix background foreground 14% }};
}

.settings input:checked + label {
  border-bottom: 2px solid {{ accent }};
  color: {{ accent }};
}

.tabs__content::-webkit-scrollbar-thumb {
  background-color: {{ mix background foreground 18% }};
}

.group {
  border-bottom: none;
}

.group__title {
  color: {{ foreground }};
}

.group__option {
  background: {{ mix background foreground 8% }};
  border-color: {{ mix background foreground 10% }};
}

.group__options-group {
  background: {{ mix background foreground 8% }};
  border-color: {{ mix background foreground 10% }};
}
.group__options-group .group__option {
  border-bottom-color: {{ mix background foreground 14% }};
}

.group__content h4 {
  color: {{ foreground }};
}

.group__content p,
.group__description p {
  color: {{ mix background foreground 80% }};
}

.group__description .text-input {
  border-bottom: solid 1px {{ mix background foreground 14% }};
  color: {{ foreground }};
}

.group__description .text-input:focus {
  border-color: {{ accent }};
  color: {{ foreground }};
}

.text-input {
  background-color: {{ mix background foreground 10% }};
  color: {{ foreground }};
  border-color: {{ mix background foreground 14% }};
}
.text-input::placeholder {
  color: {{ mix background foreground 55% }};
}

.tags__tag {
  background: {{ blue }};
  color: {{ background }};
}
.tags__tag:hover, .tags__tag:focus-within {
  background: {{ magenta }};
}

.tags__tag__text {
  color: inherit;
}

.tags__tag__remove {
  color: inherit;
  opacity: 0.8;
}
.tags__tag__remove:hover {
  opacity: 1;
}

.button {
  background: {{ mix background foreground 8% }};
  color: {{ foreground }};
  border-color: {{ mix background foreground 14% }};
}
.button:hover {
  background: {{ mix background foreground 10% }};
}
.button.primary {
  background: {{ accent }};
  color: {{ background }};
}
.button.primary:hover {
  background: {{ blue }};
}

.select-input {
  background-color: {{ mix background foreground 8% }};
  color: {{ foreground }};
  border-color: {{ mix background foreground 14% }};
}

.select-input option {
  background-color: {{ mix background foreground 8% }};
}

.select-input option:disabled {
  color: {{ mix background foreground 55% }};
}

.hotkey-binding kbd {
  background: {{ accent }};
  color: {{ background }};
}

.hotkey-binding.editing {
  background: {{ mix background foreground 10% }};
}

.switch {
  border: none;
  background-color: transparent;
}

.switch input:checked + .switch__slider {
  background-color: {{ accent }};
}

.switch input:checked + .switch__slider::before {
  background-color: {{ background }};
}

.switch input:focus + .switch__slider {
  box-shadow: none;
}

.switch:has(:focus-visible) {
  outline: 2px solid {{ accent }};
  outline-offset: 2px;
  border-radius: 40px;
}

.switch__slider {
  background-color: {{ mix background foreground 18% }};
}

.switch__slider::before {
  background-color: {{ mix background foreground 55% }};
}

.textarea {
  background: {{ mix background foreground 8% }};
  color: {{ mix background foreground 80% }};
  border-color: {{ mix background foreground 14% }};
}

.footer__note {
  color: {{ mix background foreground 55% }};
}

.footer__button {
  color: {{ cyan }};
}

.footer__button:hover {
  color: {{ green }};
}

.external-link {
  color: {{ cyan }};
}
.external-link:hover {
  color: {{ green }};
}

.file-msg {
  color: {{ cyan }} !important;
}

#tidal-hifi-titlebar {
  background: {{ mix background foreground 4% }} !important;
}

[class*=sidebarWrapper] {
  background-color: {{ mix background foreground 4% }};
}

#sidebar [class*=header_] {
  background-color: {{ mix background foreground 4% }};
}

[class*=_sectionHeader_] {
  background-color: {{ mix background foreground 4% }} !important;
}

[class*=logoWrapper] {
  background-color: {{ mix background foreground 4% }};
}

[class*=logoButton],
[data-test=sidebar-logo] {
  color: {{ foreground }};
}

[class*=versionBadge] {
  color: {{ mix background foreground 55% }};
}

[class*=submenu_] {
  background-color: {{ mix background foreground 8% }};
  border-color: {{ mix background foreground 14% }};
}

[class*=submenuItem] {
  color: {{ mix background foreground 55% }};
}
[class*=submenuItem]:hover {
  background-color: {{ mix background foreground 18% }};
  color: {{ foreground }};
}

[class*=collapseButton],
[data-test=sidebar-collapse],
[data-test=sidebar-expand] {
  color: {{ mix background foreground 55% }};
}
[class*=collapseButton]:hover,
[data-test=sidebar-collapse]:hover,
[data-test=sidebar-expand]:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}

[data-test=shortcut-list] [class*=shortcutItem] {
  color: {{ mix background foreground 80% }};
}
[data-test=shortcut-list] [class*=shortcutItem]:hover {
  background-color: {{ mix background foreground 18% }};
}
[data-test=shortcut-list] [class*=textWrapper] {
  color: {{ mix background foreground 80% }};
}

[data-test=create-folder-or-playlist] {
  color: {{ mix background foreground 55% }};
}
[data-test=create-folder-or-playlist]:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}

[class*=_header_]::before {
  -webkit-backdrop-filter: none !important;
  backdrop-filter: none !important;
  background: transparent !important;
}

[class*=logo_][class*=logoVisible] {
  color: {{ foreground }};
}

[data-test=header-profile-menu-button],
[class*=profileMenuButton] {
  color: {{ mix background foreground 55% }};
}
[data-test=header-profile-menu-button]:hover,
[class*=profileMenuButton]:hover {
  color: {{ foreground }};
}

[class*=profilePicture] {
  border-color: {{ mix background foreground 10% }};
}

[class*=searchField] {
  background-color: {{ mix background foreground 4% }};
  color: {{ foreground }};
  border-color: transparent;
  border-radius: 8px;
}
[class*=searchField]::placeholder {
  color: {{ mix background foreground 55% }};
}
[class*=searchField]:focus, [class*=searchField]:focus-within {
  border-color: {{ mix background foreground 14% }};
  background-color: {{ mix background foreground 8% }};
}

[class*=searchFieldWithPopover] [class*=container] {
  background-color: {{ mix background foreground 4% }};
  border-color: transparent;
  border-radius: 8px;
}
[class*=searchFieldWithPopover] [class*=container]:focus-within {
  border-color: {{ mix background foreground 14% }};
  background-color: {{ mix background foreground 8% }};
}

[data-test=search-popover-container] {
  background-color: {{ mix background foreground 8% }};
}

.mainContent {
  color: {{ foreground }};
  background-color: {{ background }};
}

[class*=pageHeader] {
  background-color: {{ background }};
}

[class*=feed_][data-test=home-page-feed],
[class*=feed_] {
  background-color: {{ background }};
}

[data-test=spotlight-banner] [class*=slide_] {
  background-color: {{ mix background foreground 8% }};
}
[data-test=spotlight-banner] [class*=leftSection] {
  color: {{ foreground }};
}
[data-test=spotlight-banner] [class*=brandingTitle] {
  color: {{ foreground }};
}

[class*=cardContainer],
[class*=card_] {
  background-color: {{ background }};
  transition: background-color 0.15s ease;
}
[class*=cardContainer]:hover,
[class*=card_]:hover {
  background-color: {{ background }};
}

[class*=textContent] {
  color: {{ foreground }};
}

[class*=subtitle] {
  color: {{ mix background foreground 55% }};
}

[class*=description] {
  color: {{ mix background foreground 80% }};
}

[class*=headerTitleContainer] {
  color: {{ foreground }};
}

[class*=headerText] {
  color: {{ foreground }};
}

[class*=marketText] {
  color: inherit;
}

[data-test=view-all-link],
[class*=viewAllButton] {
  color: {{ cyan }};
}
[data-test=view-all-link]:hover,
[class*=viewAllButton]:hover {
  color: {{ blue }};
}

[class*=overlay] [class*=css-75d7zy] {
  background-color: {{ accent }};
  color: {{ mix background foreground 4% }};
}

[class*=playButtonContainer] [class*=playButtonInner] {
  background-color: {{ accent }};
}

[class*=headerContainer] {
  background-color: {{ background }};
}

[class*=detailContainer] {
  background-color: {{ background }};
}

[class*=sortButton] {
  color: {{ mix background foreground 55% }};
}
[class*=sortButton]:hover {
  color: {{ foreground }};
}

[class*=trackListWrapper] {
  background-color: {{ background }};
}

[data-test=tracklist-row],
[class*=trackRow_] {
  color: {{ mix background foreground 80% }};
}
[data-test=tracklist-row]:hover,
[class*=trackRow_]:hover {
  background-color: {{ mix background foreground 18% }};
  color: {{ foreground }};
}
[data-test=tracklist-row][data-status=playing], [data-test=tracklist-row][data-test-is-playing=true],
[class*=trackRow_][data-status=playing],
[class*=trackRow_][data-test-is-playing=true] {
  color: {{ accent }};
  background-color: {{ selection_background }};
}

[class*=album] {
  color: {{ mix background foreground 80% }};
}

[class*=favoriteButton] {
  color: {{ mix background foreground 55% }};
}
[class*=favoriteButton]:hover {
  color: {{ red }};
}
[class*=favoriteButton][aria-checked=true] {
  color: {{ red }};
}

[data-test=explicit-badge],
[class*=explicitBadge],
[data-test=quality-badge-LOSSLESS],
[class*=qualityBadgeContainer] {
  color: {{ mix background foreground 55% }};
}

#footerPlayer [class*=background_] {
  background-color: {{ mix background foreground 4% }} !important;
}

[class*=playerContent] {
  background-color: {{ mix background foreground 4% }};
}

[data-test=track-info],
[class*=trackInfo] {
  color: {{ foreground }};
}

[class*=artworkContainer],
[data-test=player-details-toggle-now-playing] {
  border-color: {{ mix background foreground 10% }};
}

[class*=trackContent] {
  color: {{ foreground }};
}

[class*=titleArtistStack] {
  color: {{ foreground }};
}

[class*=titleContainer] a {
  color: {{ foreground }};
}
[class*=titleContainer] a:hover {
  color: {{ blue }};
}

[class*=artist_] [class*=item_],
[class*=artist_] [class*=link_] {
  color: {{ mix background foreground 80% }};
}
[class*=artist_] [class*=item_]:hover,
[class*=artist_] [class*=link_]:hover {
  color: {{ blue }};
}

[class*=playingFromText] a {
  color: {{ cyan }};
}
[class*=playingFromText] a:hover {
  color: {{ blue }};
}

#footerPlayer [class*=actions_] button {
  color: {{ mix background foreground 55% }};
}
#footerPlayer [class*=actions_] button:hover {
  color: {{ foreground }};
}

[class*=blockButton] {
  color: {{ mix background foreground 55% }};
}
[class*=blockButton]:hover {
  color: {{ foreground }};
}

[class*=contextMenuButton] {
  color: {{ mix background foreground 55% }};
}
[class*=contextMenuButton]:hover {
  color: {{ foreground }};
}

[class*=centerSection] {
  background-color: transparent;
}

#playbackControlBar button[aria-checked=true] path,
[data-test=play-controls] button[aria-checked=true] path {
  fill: {{ accent }};
}
#playbackControlBar button.withBackground, #playbackControlBar button[class*=activeButton],
[data-test=play-controls] button.withBackground,
[data-test=play-controls] button[class*=activeButton] {
  background-color: {{ mix background foreground 8% }};
}

[class*=shuffleButton][aria-checked=true],
[data-test=shuffle][aria-checked=true] {
  color: {{ accent }};
}

[class*=repeatButton][aria-checked=true],
[data-test=repeat][aria-checked=true] {
  color: {{ accent }};
}

[class*=skipButton] {
  color: {{ mix background foreground 55% }};
}
[class*=skipButton]:hover {
  color: {{ foreground }};
}

[class*=playbackButton],
[data-test=play-controls] [class*=playButtonInner] {
  color: {{ foreground }};
  background-color: transparent;
}

[class*=scrubberRow] {
  color: {{ mix background foreground 55% }};
}

[class*=scrubberBar] {
  background-color: {{ mix background foreground 18% }};
}

[class*=scrubberTime],
[class*=scrubberTimeText] {
  color: {{ mix background foreground 55% }};
}

[class*=fillingBlock][class*=indicator] {
  background-color: {{ accent }};
}

[class*=fillingBlock][class*=range] {
  background-color: {{ mix background foreground 18% }};
}

[class*=knob] {
  background-color: {{ accent }};
}

[class*=toolTip] {
  background-color: {{ mix background foreground 10% }};
  color: {{ foreground }};
}

[class*=rightSection] {
  color: {{ mix background foreground 55% }};
}

[class*=utilityContainer] {
  color: {{ mix background foreground 55% }};
}

[class*=utilityButtons] button {
  color: {{ mix background foreground 55% }};
}
[class*=utilityButtons] button:hover {
  color: {{ foreground }};
}

[data-test=play-queue-button] {
  color: {{ mix background foreground 55% }};
  background-color: transparent !important;
}
[data-test=play-queue-button]:hover {
  color: {{ foreground }};
}
[data-test=play-queue-button][aria-pressed=true] {
  color: {{ accent }};
}

[data-test=volume] {
  color: {{ mix background foreground 55% }};
}
[data-test=volume]:hover {
  color: {{ foreground }};
}

[class*=sliderContainer] {
  background-color: transparent;
}

[class*=newNowPlaying] {
  background-color: {{ background }} !important;
  background-image: none !important;
  --market-button-focus-ring-color: transparent;
  --market-core-focus-ring-color: {{ accent }};
}

[data-test=now-playing-similar-tracks] [class*=radioSection] [class*=card_] {
  background-color: transparent;
}
[data-test=now-playing-similar-tracks] [class*=radioSection] [class*=contentContainer] {
  color: {{ mix background foreground 80% }};
}
[data-test=now-playing-similar-tracks] [class*=radioSection] [class*=subtitle] {
  color: {{ mix background foreground 55% }};
}

[data-test=now-playing-mixes-and-radio-header],
[data-test=now-playing-mixes-and-radio-scroll] {
  background-color: transparent !important;
  background: transparent !important;
  border: none !important;
  box-shadow: none !important;
}

[data-test=now-playing-mixes-and-radio-scroll] [class*=card] {
  background-color: transparent !important;
}

#playQueueSidebar {
  background-color: {{ mix background foreground 4% }} !important;
  background: {{ mix background foreground 4% }} !important;
  border: none !important;
  border-color: transparent !important;
  border-width: 0 !important;
  box-shadow: none !important;
  outline: none !important;
}
#playQueueSidebar > * {
  background-color: {{ mix background foreground 4% }} !important;
  border: none !important;
  box-shadow: none !important;
}

[class*=playQueueWrapper] {
  background-color: {{ mix background foreground 4% }};
}

[data-test=playqueue-header] {
  background-color: {{ mix background foreground 4% }};
}
[data-test=playqueue-header] [class*=headerButton] {
  color: {{ mix background foreground 55% }};
}
[data-test=playqueue-header] [class*=headerButton]:hover {
  color: {{ foreground }};
}

[data-test=playqueue-save-button],
[data-test=playqueue-close-button] {
  color: {{ mix background foreground 55% }};
}
[data-test=playqueue-save-button]:hover,
[data-test=playqueue-close-button]:hover {
  color: {{ foreground }};
}

[data-test=playqueue-title] {
  color: {{ foreground }};
}

[class*=playQueueItemsContainer],
[data-test=playqueue] {
  background-color: transparent;
}

[class*=playQueueItems] {
  background-color: transparent;
}

#playQueueSidebar [class*=stickyHeader] {
  background-color: {{ mix background foreground 4% }};
  color: {{ foreground }};
}

[data-test=playqueue-item] {
  color: {{ mix background foreground 80% }};
  background-color: transparent;
  border-bottom: 1px solid {{ mix background foreground 10% }};
}
[data-test=playqueue-item]:hover {
  background-color: {{ mix background foreground 18% }};
}
[data-test=playqueue-item] img {
  border-radius: 4px;
}
[data-test=playqueue-item] [class*=artist] {
  color: {{ mix background foreground 55% }};
}
[data-test=playqueue-item] [class*=duration] {
  color: {{ mix background foreground 55% }};
}

[class*=dragHandle] {
  color: {{ mix background foreground 55% }};
}
[class*=dragHandle]:hover {
  color: {{ foreground }};
}

[data-test=playqueue-item] [class*=more],
[data-test=playqueue-item] [class*=menu] {
  color: {{ mix background foreground 55% }};
}
[data-test=playqueue-item] [class*=more]:hover,
[data-test=playqueue-item] [class*=menu]:hover {
  color: {{ foreground }};
}

#playQueueSidebar [class*=actions_] button {
  color: {{ mix background foreground 55% }};
}
#playQueueSidebar [class*=actions_] button:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}

[class*=removeButton],
[data-test=remove-button] {
  color: {{ mix background foreground 55% }};
}
[class*=removeButton]:hover,
[data-test=remove-button]:hover {
  color: {{ red }};
  background-color: {{ mix background foreground 18% }};
}

[class*=bottomGradient] {
  background: linear-gradient(transparent, {{ mix background foreground 4% }});
}

[data-test=playqueue-scroll]::-webkit-scrollbar {
  width: 6px;
}
[data-test=playqueue-scroll]::-webkit-scrollbar-thumb {
  background-color: {{ mix background foreground 18% }};
  border-radius: 3px;
}
[data-test=playqueue-scroll]::-webkit-scrollbar-track {
  background-color: transparent;
}

[class*=notificationWrapper] {
  color: {{ foreground }};
}

[class*=marketButton][class*=primary] {
  background-color: {{ accent }};
  color: {{ mix background foreground 4% }};
}
[class*=marketButton][class*=primary]:hover {
  opacity: 0.9;
}
[class*=marketButton][class*=secondary] {
  background-color: {{ mix background foreground 8% }};
  color: {{ foreground }};
  border-color: {{ mix background foreground 14% }};
}
[class*=marketButton][class*=secondary]:hover {
  background-color: {{ mix background foreground 18% }};
}
[class*=marketButton][class*=tertiary] {
  color: {{ mix background foreground 55% }};
}
[class*=marketButton][class*=tertiary]:hover {
  color: {{ foreground }};
  background-color: {{ mix background foreground 18% }};
}

#tidal-hifi-titlebar {
  background: {{ mix background foreground 4% }} !important;
}

/* Omarchy additions, appended by dev/build-template.

   Tidal's web app only has a dark mode, so tidal-hifi's built-in themes (all
   dark) never retint its own text and surface colors. Light Omarchy themes
   need that, so the neutral colors of Tidal's two design systems are mapped
   onto the palette here: text is the foreground, surfaces are the foreground
   mixed over the background, as in the rest of this file.

   Tidal writes its "market" tokens as an inline style on the [data-market-theme]
   element, so they need !important to win. The "wave" tokens live on :root. */

[data-market-theme] {
  --market-core-text-10-color: {{ foreground }} !important;
  --market-core-text-20-color: color-mix(in srgb, {{ foreground }} 70%, transparent) !important;
  --market-core-text-30-color: color-mix(in srgb, {{ foreground }} 45%, transparent) !important;
  --market-core-text-inverse-color: {{ background }} !important;
  --market-core-fill-10-color: {{ foreground }} !important;
  --market-core-fill-20-color: color-mix(in srgb, {{ foreground }} 35%, transparent) !important;
  --market-core-fill-30-color: color-mix(in srgb, {{ foreground }} 15%, transparent) !important;
  --market-core-fill-40-color: color-mix(in srgb, {{ foreground }} 8%, transparent) !important;
  --market-core-fill-50-color: color-mix(in srgb, {{ foreground }} 5%, transparent) !important;
  --market-core-fill-inverse-color: {{ background }} !important;
  --market-core-surface-5-color: {{ background }} !important;
  --market-core-surface-10-color: {{ mix background foreground 4% }} !important;
  --market-core-surface-20-color: {{ mix background foreground 8% }} !important;
  --market-core-surface-30-color: {{ mix background foreground 14% }} !important;
  --market-core-surface-inverse-color: {{ foreground }} !important;
  --market-core-emphasis-10-color: color-mix(in srgb, {{ foreground }} 95%, transparent) !important;
  --market-core-emphasis-20-color: color-mix(in srgb, {{ foreground }} 35%, transparent) !important;
  --market-core-emphasis-30-color: color-mix(in srgb, {{ foreground }} 15%, transparent) !important;
  --market-core-emphasis-40-color: color-mix(in srgb, {{ foreground }} 8%, transparent) !important;
  --market-core-emphasis-fill-color: {{ foreground }} !important;
  --market-core-emphasis-text-color: {{ foreground }} !important;
  --market-core-focus-color: {{ accent }} !important;
  --market-core-focus-ring-color: {{ accent }} !important;
}

html:root {
  --wave-color-solid-base-fill: {{ background }};
  --wave-color-solid-base-bright: {{ mix background foreground 4% }};
  --wave-color-solid-base-brighter: {{ mix background foreground 8% }};
  --wave-color-solid-base-brightest: {{ mix background foreground 14% }};
  --wave-color-solid-contrast-fill: {{ foreground }};
  --wave-color-solid-contrast-dark: {{ mix background foreground 85% }};
  --wave-color-solid-contrast-darker: {{ mix background foreground 70% }};
  --wave-color-solid-contrast-darkest: {{ mix background foreground 45% }};
  --wave-color-opacity-contrast-fill-ultra-thin: color-mix(in srgb, {{ foreground }} 10%, transparent);
  --wave-color-opacity-contrast-fill-thin: color-mix(in srgb, {{ foreground }} 20%, transparent);
  --wave-color-opacity-contrast-fill-regular: color-mix(in srgb, {{ foreground }} 40%, transparent);
  --wave-color-opacity-contrast-fill-thick: color-mix(in srgb, {{ foreground }} 60%, transparent);
  --wave-color-opacity-contrast-fill-ultra-thick: color-mix(in srgb, {{ foreground }} 80%, transparent);
  --wave-color-opacity-contrast-fill-transparent: {{ foreground }};
  --wave-color-opacity-base-fill-ultra-thin: color-mix(in srgb, {{ background }} 10%, transparent);
  --wave-color-opacity-base-fill-thin: color-mix(in srgb, {{ background }} 20%, transparent);
  --wave-color-opacity-base-fill-regular: color-mix(in srgb, {{ background }} 40%, transparent);
  --wave-color-opacity-base-fill-thick: color-mix(in srgb, {{ background }} 60%, transparent);
  --wave-color-opacity-base-fill-ultra-thick: color-mix(in srgb, {{ background }} 80%, transparent);
  --wave-color-opacity-base-fill-transparent: {{ background }};
  --wave-color-opacity-base-bright-thin: color-mix(in srgb, {{ mix background foreground 4% }} 20%, transparent);
  --wave-color-opacity-base-bright-thick: color-mix(in srgb, {{ mix background foreground 4% }} 60%, transparent);
  --wave-color-opacity-base-bright-ultra-thick: color-mix(in srgb, {{ mix background foreground 4% }} 80%, transparent);
  --wave-color-opacity-base-bright-transparent: {{ mix background foreground 4% }};
  --wave-color-opacity-base-brighter-ultra-thick: color-mix(in srgb, {{ mix background foreground 8% }} 80%, transparent);
  --wave-color-opacity-base-brightest-ultra-thin: color-mix(in srgb, {{ mix background foreground 14% }} 10%, transparent);
  --wave-color-opacity-base-brightest-thin: color-mix(in srgb, {{ mix background foreground 14% }} 20%, transparent);
  --wave-color-opacity-base-brightest-regular: color-mix(in srgb, {{ mix background foreground 14% }} 40%, transparent);
}

/* The frosted glass behind the player bar, the search field and small headers. */
html:root {
  --frosted-glass-surface: color-mix(in srgb, {{ mix background foreground 8% }} 75%, transparent);
  --frosted-glass-nav-surface: color-mix(in srgb, {{ background }} 55%, transparent);
  --frosted-glass-floating-surface: color-mix(in srgb, {{ mix background foreground 4% }} 75%, transparent);
  --frosted-glass-stroke: 0 0 0 0.5px color-mix(in srgb, {{ foreground }} 5%, transparent),
    inset 0 0 0 1px color-mix(in srgb, {{ foreground }} 4%, transparent);
}

/* Spots that use a fixed white instead of a token. */
#sidebar [class*=_navigationItem_][class*=_selected_] {
  color: {{ foreground }};
}

#footerPlayer [class*=_scrubberTime_],
#footerPlayer [class*=_scrubberTimeText_] {
  color: {{ mix background foreground 70% }};
}
