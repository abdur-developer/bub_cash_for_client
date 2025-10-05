<?php require "includes/chack_users.php"; ?>
<html lang="en" oncontextmenu="return false;">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1, minimum-scale=1, maximum-scale=1, viewport-fit=cover" />
        <meta name="theme-color" content="#000000" />
        <title>EASYTAKA.COM - টাকা আয়ের সহজ উপায় - Dashboard</title>
        <meta name="title" content="EASYTAKA.COM - টাকা আয়ের সহজ উপায় - Dashboard" />
        <meta name="description" content="Fanfare49" />
        <meta name="keywords" content="OK" />
        <link rel="shortcut icon" href="https://www.fanfare49.com/assets/images/logoIcon/favicon.png" type="image/x-icon" />

        <link rel="apple-touch-icon" href="https://www.fanfare49.com/assets/images/logoIcon/logo.png" />
        <meta name="apple-mobile-web-app-capable" content="yes" />
        <meta name="apple-mobile-web-app-status-bar-style" content="black" />
        <meta name="apple-mobile-web-app-title" content="EASYTAKA.COM - টাকা আয়ের সহজ উপায় - Dashboard" />

        <meta name="twitter:card" content="summary_large_image" />

        <script src="https://cdn.tailwindcss.com"></script>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="" />
        <link href="https://fonts.googleapis.com/css2?family=Kanit:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&amp;display=swap" rel="stylesheet" />
        <style>
            * {
                font-family: "Poppins", sans-serif;
                -webkit-touch-callout: none;
                -webkit-user-select: none;
                -moz-user-select: none;
                user-select: none;
                box-sizing: border-box;
                padding: 0;
                margin: 0;
            }

            /* Theme Preview Box */
            .theme-preview {
                background: var(--theme-bg);
                color: var(--theme-text);
                transition: background 0.5s ease, color 0.5s ease;
            }

            /* Theme Buttons */
            .theme-button {
                width: 25px;
                height: 25px;
                border: 1px solid #ddd;
                border-radius: 50%;
                cursor: pointer;
                transition: transform 0.2s ease-in-out, box-shadow 0.3s ease;
            }

            .theme-button:hover {
                transform: scale(1.1);
                box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.2);
            }

            /* Theme Colors */

            .abdur-1 {
                --theme-bg: linear-gradient(90deg, #12c2e9, #c471ed, #f64f59);
                --theme-text: white;
                --theme-font-text: #9b10cf;
            }
            .abdur-2 {
                --theme-bg: linear-gradient(90deg, rgba(79, 48, 142, 1) 46%, rgba(114, 88, 164, 1) 93%);
                --theme-text: white;
                --theme-font-text: #533490;
            }
            .abdur-3 {
                --theme-bg: linear-gradient(90deg, #00c6ff, #0072ff);
                --theme-text: white;
                --theme-font-text: #005ecb;
            }

            .abdur-4 {
                --theme-bg: linear-gradient(90deg, #6a11cb, #2575fc);
                --theme-text: white;
                --theme-font-text: #4b0082;
            }

            .abdur-5 {
                --theme-bg: linear-gradient(90deg, #f12711, #f5af19);
                --theme-text: white;
                --theme-font-text: #d76d00;
            }

            .abdur-6 {
                --theme-bg: linear-gradient(90deg, #11998e, #38ef7d);
                --theme-text: white;
                --theme-font-text: #0d8a60;
            }
            #nprogress {
                pointer-events: none;
            }

            #nprogress .bar {
                background: #b72b41;
                position: fixed;
                z-index: 9999;
                top: 0;
                left: 0;
                width: 100%;
                height: 3px;
            }

            #nprogress .peg {
                display: block;
                position: absolute;
                right: 0px;
                width: 100px;
                height: 100%;
                box-shadow: 0 0 10px #b72b41, 0 0 5px #b72b41;
                opacity: 1;
                -webkit-transform: rotate(3deg) translate(0px, -4px);
                -ms-transform: rotate(3deg) translate(0px, -4px);
                transform: rotate(3deg) translate(0px, -4px);
            }

            #nprogress .spinner {
                display: block;
                position: fixed;
                z-index: 1031;
                top: 15px;
                right: 15px;
            }

            #nprogress .spinner-icon {
                width: 18px;
                height: 18px;
                box-sizing: border-box;
                border: solid 2px transparent;
                border-top-color: #b72b41;
                border-left-color: #b72b41;
                border-radius: 50%;
                -webkit-animation: nprogresss-spinner 400ms linear infinite;
                animation: nprogress-spinner 400ms linear infinite;
            }

            .nprogress-custom-parent {
                overflow: hidden;
                position: relative;
            }

            .nprogress-custom-parent #nprogress .spinner,
            .nprogress-custom-parent #nprogress .bar {
                position: absolute;
            }

            @-webkit-keyframes nprogress-spinner {
                0% {
                    -webkit-transform: rotate(0deg);
                }

                100% {
                    -webkit-transform: rotate(360deg);
                }
            }

            @keyframes nprogress-spinner {
                0% {
                    transform: rotate(0deg);
                }

                100% {
                    transform: rotate(360deg);
                }
            }
        </style>
        <style>
            *,
            ::before,
            ::after {
                --tw-border-spacing-x: 0;
                --tw-border-spacing-y: 0;
                --tw-translate-x: 0;
                --tw-translate-y: 0;
                --tw-rotate: 0;
                --tw-skew-x: 0;
                --tw-skew-y: 0;
                --tw-scale-x: 1;
                --tw-scale-y: 1;
                --tw-pan-x: ;
                --tw-pan-y: ;
                --tw-pinch-zoom: ;
                --tw-scroll-snap-strictness: proximity;
                --tw-gradient-from-position: ;
                --tw-gradient-via-position: ;
                --tw-gradient-to-position: ;
                --tw-ordinal: ;
                --tw-slashed-zero: ;
                --tw-numeric-figure: ;
                --tw-numeric-spacing: ;
                --tw-numeric-fraction: ;
                --tw-ring-inset: ;
                --tw-ring-offset-width: 0px;
                --tw-ring-offset-color: #fff;
                --tw-ring-color: rgb(59 130 246 / 0.5);
                --tw-ring-offset-shadow: 0 0 #0000;
                --tw-ring-shadow: 0 0 #0000;
                --tw-shadow: 0 0 #0000;
                --tw-shadow-colored: 0 0 #0000;
                --tw-blur: ;
                --tw-brightness: ;
                --tw-contrast: ;
                --tw-grayscale: ;
                --tw-hue-rotate: ;
                --tw-invert: ;
                --tw-saturate: ;
                --tw-sepia: ;
                --tw-drop-shadow: ;
                --tw-backdrop-blur: ;
                --tw-backdrop-brightness: ;
                --tw-backdrop-contrast: ;
                --tw-backdrop-grayscale: ;
                --tw-backdrop-hue-rotate: ;
                --tw-backdrop-invert: ;
                --tw-backdrop-opacity: ;
                --tw-backdrop-saturate: ;
                --tw-backdrop-sepia: ;
                --tw-contain-size: ;
                --tw-contain-layout: ;
                --tw-contain-paint: ;
                --tw-contain-style: ;
            }
            ::backdrop {
                --tw-border-spacing-x: 0;
                --tw-border-spacing-y: 0;
                --tw-translate-x: 0;
                --tw-translate-y: 0;
                --tw-rotate: 0;
                --tw-skew-x: 0;
                --tw-skew-y: 0;
                --tw-scale-x: 1;
                --tw-scale-y: 1;
                --tw-pan-x: ;
                --tw-pan-y: ;
                --tw-pinch-zoom: ;
                --tw-scroll-snap-strictness: proximity;
                --tw-gradient-from-position: ;
                --tw-gradient-via-position: ;
                --tw-gradient-to-position: ;
                --tw-ordinal: ;
                --tw-slashed-zero: ;
                --tw-numeric-figure: ;
                --tw-numeric-spacing: ;
                --tw-numeric-fraction: ;
                --tw-ring-inset: ;
                --tw-ring-offset-width: 0px;
                --tw-ring-offset-color: #fff;
                --tw-ring-color: rgb(59 130 246 / 0.5);
                --tw-ring-offset-shadow: 0 0 #0000;
                --tw-ring-shadow: 0 0 #0000;
                --tw-shadow: 0 0 #0000;
                --tw-shadow-colored: 0 0 #0000;
                --tw-blur: ;
                --tw-brightness: ;
                --tw-contrast: ;
                --tw-grayscale: ;
                --tw-hue-rotate: ;
                --tw-invert: ;
                --tw-saturate: ;
                --tw-sepia: ;
                --tw-drop-shadow: ;
                --tw-backdrop-blur: ;
                --tw-backdrop-brightness: ;
                --tw-backdrop-contrast: ;
                --tw-backdrop-grayscale: ;
                --tw-backdrop-hue-rotate: ;
                --tw-backdrop-invert: ;
                --tw-backdrop-opacity: ;
                --tw-backdrop-saturate: ;
                --tw-backdrop-sepia: ;
                --tw-contain-size: ;
                --tw-contain-layout: ;
                --tw-contain-paint: ;
                --tw-contain-style: ;
            } /* ! tailwindcss v3.4.16 | MIT License | https://tailwindcss.com */
            *,
            ::after,
            ::before {
                box-sizing: border-box;
                border-width: 0;
                border-style: solid;
                border-color: #e5e7eb;
            }
            ::after,
            ::before {
                --tw-content: "";
            }
            :host,
            html {
                line-height: 1.5;
                -webkit-text-size-adjust: 100%;
                -moz-tab-size: 4;
                tab-size: 4;
                font-family: ui-sans-serif, system-ui, sans-serif, "Apple Color Emoji", "Segoe UI Emoji", "Segoe UI Symbol", "Noto Color Emoji";
                font-feature-settings: normal;
                font-variation-settings: normal;
                -webkit-tap-highlight-color: transparent;
            }
            body {
                margin: 0;
                line-height: inherit;
            }
            hr {
                height: 0;
                color: inherit;
                border-top-width: 1px;
            }
            abbr:where([title]) {
                -webkit-text-decoration: underline dotted;
                text-decoration: underline dotted;
            }
            h1,
            h2,
            h3,
            h4,
            h5,
            h6 {
                font-size: inherit;
                font-weight: inherit;
            }
            a {
                color: inherit;
                text-decoration: inherit;
            }
            b,
            strong {
                font-weight: bolder;
            }
            code,
            kbd,
            pre,
            samp {
                font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", "Courier New", monospace;
                font-feature-settings: normal;
                font-variation-settings: normal;
                font-size: 1em;
            }
            small {
                font-size: 80%;
            }
            sub,
            sup {
                font-size: 75%;
                line-height: 0;
                position: relative;
                vertical-align: baseline;
            }
            sub {
                bottom: -0.25em;
            }
            sup {
                top: -0.5em;
            }
            table {
                text-indent: 0;
                border-color: inherit;
                border-collapse: collapse;
            }
            button,
            input,
            optgroup,
            select,
            textarea {
                font-family: inherit;
                font-feature-settings: inherit;
                font-variation-settings: inherit;
                font-size: 100%;
                font-weight: inherit;
                line-height: inherit;
                letter-spacing: inherit;
                color: inherit;
                margin: 0;
                padding: 0;
            }
            button,
            select {
                text-transform: none;
            }
            button,
            input:where([type="button"]),
            input:where([type="reset"]),
            input:where([type="submit"]) {
                -webkit-appearance: button;
                background-color: transparent;
                background-image: none;
            }
            :-moz-focusring {
                outline: auto;
            }
            :-moz-ui-invalid {
                box-shadow: none;
            }
            progress {
                vertical-align: baseline;
            }
            ::-webkit-inner-spin-button,
            ::-webkit-outer-spin-button {
                height: auto;
            }
            [type="search"] {
                -webkit-appearance: textfield;
                outline-offset: -2px;
            }
            ::-webkit-search-decoration {
                -webkit-appearance: none;
            }
            ::-webkit-file-upload-button {
                -webkit-appearance: button;
                font: inherit;
            }
            summary {
                display: list-item;
            }
            blockquote,
            dd,
            dl,
            figure,
            h1,
            h2,
            h3,
            h4,
            h5,
            h6,
            hr,
            p,
            pre {
                margin: 0;
            }
            fieldset {
                margin: 0;
                padding: 0;
            }
            legend {
                padding: 0;
            }
            menu,
            ol,
            ul {
                list-style: none;
                margin: 0;
                padding: 0;
            }
            dialog {
                padding: 0;
            }
            textarea {
                resize: vertical;
            }
            input::placeholder,
            textarea::placeholder {
                opacity: 1;
                color: #9ca3af;
            }
            [role="button"],
            button {
                cursor: pointer;
            }
            :disabled {
                cursor: default;
            }
            audio,
            canvas,
            embed,
            iframe,
            img,
            object,
            svg,
            video {
                display: block;
                vertical-align: middle;
            }
            img,
            video {
                max-width: 100%;
                height: auto;
            }
            [hidden]:where(:not([hidden="until-found"])) {
                display: none;
            }
            .absolute {
                position: absolute;
            }
            .relative {
                position: relative;
            }
            .right-3 {
                right: 0.75rem;
            }
            .top-3 {
                top: 0.75rem;
            }
            .my-2 {
                margin-top: 0.5rem;
                margin-bottom: 0.5rem;
            }
            .mb-1 {
                margin-bottom: 0.25rem;
            }
            .mb-10 {
                margin-bottom: 2.5rem;
            }
            .mt-2 {
                margin-top: 0.5rem;
            }
            .inline-block {
                display: inline-block;
            }
            .flex {
                display: flex;
            }
            .grid {
                display: grid;
            }
            .h-12 {
                height: 3rem;
            }
            .h-6 {
                height: 1.5rem;
            }
            .min-h-screen {
                min-height: 100vh;
            }
            .w-12 {
                width: 3rem;
            }
            .w-6 {
                width: 1.5rem;
            }
            .w-full {
                width: 100%;
            }
            .cursor-pointer {
                cursor: pointer;
            }
            .grid-cols-4 {
                grid-template-columns: repeat(4, minmax(0, 1fr));
            }
            .flex-col {
                flex-direction: column;
            }
            .items-center {
                align-items: center;
            }
            .items-baseline {
                align-items: baseline;
            }
            .justify-start {
                justify-content: flex-start;
            }
            .gap-3 {
                gap: 0.75rem;
            }
            .gap-2 {
                gap: 0.5rem;
            }
            .\!rounded-full {
                border-radius: 9999px !important;
            }
            .rounded-full {
                border-radius: 9999px;
            }
            .rounded-lg {
                border-radius: 0.5rem;
            }
            .rounded {
                border-radius: 0.25rem;
            }
            .border-2 {
                border-width: 2px;
            }
            .border-white {
                --tw-border-opacity: 1;
                border-color: rgb(255 255 255 / var(--tw-border-opacity, 1));
            }
            .bg-\[\#ffedfa\] {
                --tw-bg-opacity: 1;
                background-color: rgb(255 237 250 / var(--tw-bg-opacity, 1));
            }
            .object-cover {
                object-fit: cover;
            }
            .object-center {
                object-position: center;
            }
            .p-2 {
                padding: 0.5rem;
            }
            .p-3 {
                padding: 0.75rem;
            }
            .px-1 {
                padding-left: 0.25rem;
                padding-right: 0.25rem;
            }
            .py-1 {
                padding-top: 0.25rem;
                padding-bottom: 0.25rem;
            }
            .py-0 {
                padding-top: 0px;
                padding-bottom: 0px;
            }
            .pt-1 {
                padding-top: 0.25rem;
            }
            .text-center {
                text-align: center;
            }
            .align-middle {
                vertical-align: middle;
            }
            .text-sm {
                font-size: 0.875rem;
                line-height: 1.25rem;
            }
            .text-xl {
                font-size: 1.25rem;
                line-height: 1.75rem;
            }
            .font-bold {
                font-weight: 700;
            }
            .text-\[\#7614ff\] {
                --tw-text-opacity: 1;
                color: rgb(118 20 255 / var(--tw-text-opacity, 1));
            }
            .text-white {
                --tw-text-opacity: 1;
                color: rgb(255 255 255 / var(--tw-text-opacity, 1));
            }
            .text-black {
                --tw-text-opacity: 1;
                color: rgb(0 0 0 / var(--tw-text-opacity, 1));
            }
            @media (min-width: 1024px) {
                .lg\:h-\[80vh\] {
                    height: 80vh;
                }
            }
        </style>
    </head>
    <body class="abdur-1" cz-shortcut-listen="true">
        <?php
            if(isset($_REQUEST['error'])){
                $error = $_REQUEST['error'];
                echo "
                <script>
                    Swal.fire({
                        icon: 'error',
                        title: 'Oops...',
                        text: '$error'
                        });
                </script>
                ";
            }
            if(isset($_REQUEST['success'])){
                $success = $_REQUEST['success'];
                echo "
                <script>
                    Swal.fire({
                        icon: 'success',
                        title: 'WOW...',
                        text: '$success'
                        });
                </script>
                ";
            }
        ?>
        <main class="flex min-h-screen mb-10 min-w-screen flex-col justify-start items-baseline">
            <div class="w-full p-2 flex items-center gap-3" style="background: var(--theme-bg);">
                <div><img src="img/temp_2/people.png" alt="avatar" class="inline-block relative object-cover object-center !rounded-full w-12 h-12 rounded-lg border-2 border-white" /></div>
                <div>
                    <h2 class="text-white text-xl mb-1"><?= $user["name"] ?></h2>
                    <span id="toggleSpan" class="bg-[#ffedfa] text-sm px-1 py-1 text-[#7614ff] rounded-full cursor-pointer flex items-center">
                        <img src="img/temp_2/icon.png" alt="" class="h-6 rounded-full w-6" /> <span id="textContent">Tap for Balance</span>
                    </span>
                </div>
            </div>
            <a href="logout.php" class="rounded-full bg-[#ffedfa] absolute top-3 right-3 p-2">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true" class="h-6 font-bold cursor-pointer w-6 text-danger">
                    <path
                        fill-rule="evenodd"
                        d="M7.5 3.75A1.5 1.5 0 006 5.25v13.5a1.5 1.5 0 001.5 1.5h6a1.5 1.5 0 001.5-1.5V15a.75.75 0 011.5 0v3.75a3 3 0 01-3 3h-6a3 3 0 01-3-3V5.25a3 3 0 013-3h6a3 3 0 013 3V9A.75.75 0 0115 9V5.25a1.5 1.5 0 00-1.5-1.5h-6zm10.72 4.72a.75.75 0 011.06 0l3 3a.75.75 0 010 1.06l-3 3a.75.75 0 11-1.06-1.06l1.72-1.72H9a.75.75 0 010-1.5h10.94l-1.72-1.72a.75.75 0 010-1.06z"
                        clip-rule="evenodd"
                    ></path>
                </svg>
            </a>

            <div class="p-2 pt-1 w-full">
                <div class="p-3 pt-1 w-full">
                    <?php
                        $sliders = mysqli_query($conn, "SELECT * FROM slider");
                        while($slider = mysqli_fetch_array($sliders)){ ?>
                            <div class="mySlides mb-1" style="display: none;">
                                <img alt="" style="border: 2px solid #7614ff; border-radius: 15px;" width="500" height="500" class="w-full lg:h-[80vh] rounded" src="<?= $slider["link"] ?>" />
                            </div>
                        <?php } ?>
                </div>

                <div class="marquee_notice" style="background: #e2136e; color: #fff; padding: 5px 0; border-radius: 10px; display: flex; align-items: center;">
                    <i class="fas fa-volume-up" style="margin-right: 10px;"></i>
                    <marquee>
                        <h5 class="align-middle text-dark" style="margin-top: 5px; margin-bottom: 0px;"><?= $sys_set['notice'] ?></h5>
                    </marquee>
                </div>

                <div class="">
                    <div class="grid grid-cols-4 gap-2 rounded-lg my-2" style="margin-top: 1.5rem;">
                        <a href="deposit.php">
                            <div class="cursor-pointer flex items-center flex-col" style="border: 3px solid #e2136e; padding: 8px; border-radius: 10px;">
                                <img width="1000" height="1000" class="h-18 cursor-pointer w-18 img-fluid" src="img/temp_2/deposit.png" />
                                <h2 class="mt-2 text-center">Deposit</h2>
                            </div>
                        </a>

                        <a href="withdraw.php">
                            <div class="cursor-pointer flex items-center flex-col" style="border: 3px solid #e2136e; padding: 8px; border-radius: 10px;">
                                <img width="1000" height="1000" class="h-18 cursor-pointer w-18 img-fluid" src="img/temp_2/withdraw.png" />
                                <h2 class="text-black mt-2 text-center">Withdraw</h2>
                            </div>
                        </a>
                        <a href="package.php">
                            <div class="cursor-pointer flex items-center flex-col" style="border: 3px solid #e2136e; padding: 8px; border-radius: 10px;">
                                <img width="1000" height="1000" class="h-18 cursor-pointer w-18 img-fluid" src="img/temp_2/plan.png" />
                                <h2 class="text-black mt-2 text-center">Plan</h2>
                            </div>
                        </a>
                        <a href="task.php">
                            <div class="cursor-pointer flex items-center flex-col" style="border: 3px solid #e2136e; padding: 8px; border-radius: 10px;">
                                <img width="1000" height="1000" class="h-18 cursor-pointer w-18 img-fluid" src="img/temp_2/task.png" />
                                <h2 class="text-black mt-2 text-center">My Task</h2>
                            </div>
                        </a>
                        <a href="profile.php">
                            <div class="cursor-pointer flex items-center flex-col" style="border: 3px solid #e2136e; padding: 8px; border-radius: 10px;">
                                <img width="1000" height="1000" class="h-18 cursor-pointer w-18 img-fluid" src="img/temp_2/profile.png" />
                                <h2 class="text-black mt-2 text-center">Profile</h2>
                            </div>
                        </a>
                        <a href="transection.php">
                            <div class="cursor-pointer flex items-center flex-col" style="border: 3px solid #e2136e; padding: 8px; border-radius: 10px;">
                                <img width="1000" height="1000" class="h-18 cursor-pointer w-18 img-fluid" src="img/temp_2/transaction.png" />
                                <h2 class="text-black mt-2 text-center">Transac</h2>
                            </div>
                        </a>
                        <a href="refer.php">
                            <div class="cursor-pointer flex items-center flex-col" style="border: 3px solid #e2136e; padding: 8px; border-radius: 10px;">
                                <img width="1000" height="1000" class="h-18 cursor-pointer w-18 img-fluid" src="img/temp_2/refer.png" />
                                <h2 class="text-black mt-2 text-center">Refer</h2>
                            </div>
                        </a>

                        <a href="helpline.php">
                            <div class="cursor-pointer flex items-center flex-col" style="border: 3px solid #e2136e; padding: 8px; border-radius: 10px;">
                                <img width="1000" height="1000" class="h-18 cursor-pointer w-18 img-fluid" src="img/temp_2/thelp1.png" />
                                <h2 class="text-black mt-2 text-center">Helpline</h2>
                            </div>
                        </a>
                    </div>
                </div>

                <a class="px-1 py-0" target="blank" href="https://">
                    <div class="cursor-pointer flex items-center flex-col" style="border: 3px solid #7614ff; padding: 10px 0px; border-radius: 10px;">
                        <img alt="" width="500" height="500" class="w-full lg:h-[80vh]" src="img/temp_2/app.png" />
                    </div>
                </a>
            </div>
        </main>

        <script src="https://www.fanfare49.com/assets/front/js/jquery.min.js"></script>
        <script>
            document.addEventListener("contextmenu", (event) => event.preventDefault());
            document.addEventListener("keydown", (event) => {
                if (event.ctrlKey || event.key === "F12" || event.key === "Escape") {
                    event.preventDefault();
                    location.reload();
                }
            });
            document.addEventListener("contextmenu", function (event) {
                if (!navigator.userAgent.match(/Android|iPhone|iPad|iPod/i)) {
                    event.preventDefault();
                }
            });
            document.addEventListener("keydown", function (event) {
                if (event.ctrlKey && (event.key === "C" || event.key === "X" || event.key === "S" || event.key === "A")) {
                    event.preventDefault();
                    location.reload();
                }
            });
            document.addEventListener("dragstart", function (event) {
                event.preventDefault();
                location.reload();
            });
            document.addEventListener("selectstart", function (event) {
                event.preventDefault();
            });
            function blockHTTrack() {
                if (navigator.userAgent.includes("HTTrack") || navigator.userAgent.includes("wget") || navigator.userAgent.includes("curl")) {
                    document.write("<h1>Access Denied</h1>");
                }
            }
        </script>
        <script src="https://www.fanfare49.com/assets/front/js/popper.min.js"></script>
        <script>
            document.addEventListener("DOMContentLoaded", () => {
                const savedTheme = localStorage.getItem("selectedTheme") || "abdur-1";
                document.body.classList.add(savedTheme);

                document.querySelectorAll(".theme-button").forEach((button) => {
                    button.addEventListener("click", () => {
                        document.body.classList.remove("abdur-1", "abdur-2", "abdur-3", "abdur-4", "abdur-5", "abdur-6");
                        document.body.classList.add(button.dataset.theme);
                        localStorage.setItem("selectedTheme", button.dataset.theme);
                    });
                });
            });
        </script>
        <link rel="stylesheet" href="https://www.fanfare49.com/assets/front/css/iziToast.min.css" />
        <script src="https://www.fanfare49.com/assets/front/js/iziToast.min.js"></script>

        <script type="text/javascript">
            (function ($, document) {
                "use strict";
                function notify(status, message) {
                    iziToast[status]({
                        message: message,
                        position: "topRight",
                    });
                }
            })(jQuery);
        </script>

        <script>
            document.addEventListener("DOMContentLoaded", function () {
                // Get the span element
                var spanElement = document.getElementById("toggleSpan");
                // Get the span containing the text content
                var textContentSpan = document.getElementById("textContent");

                spanElement.addEventListener("click", function () {
                    if (textContentSpan.textContent.trim() === "Tap for Balance") {
                        textContentSpan.textContent = <?= $user['balance'] ?>;
                        // Automatically revert after 5 seconds
                        setTimeout(function () {
                            textContentSpan.textContent = "Tap for Balance";
                        }, 5000); // 5000 milliseconds = 5 seconds
                    } else {
                        textContentSpan.textContent = "Tap for Balance";
                    }
                });
            });
        </script>

        <script>
            // Get the modal
            var modal = document.getElementById("myModal");

            // Get the button that opens the modal
            var btn = document.getElementById("myBtn");

            // Get the <span> element that closes the modal
            var span = document.getElementsByClassName("close")[0];

            // When the user clicks the button, open the modal
            btn.onclick = function () {
                modal.style.display = "block";
            };

            // When the user clicks on <span> (x), close the modal
            span.onclick = function () {
                modal.style.display = "none";
            };

            // When the user clicks anywhere outside of the modal, close it
            window.onclick = function (event) {
                if (event.target == modal) {
                    modal.style.display = "none";
                }
            };
        </script>
        <script>
            let slideIndex = 0;
            showSlides();

            function showSlides() {
                let i;
                let slides = document.getElementsByClassName("mySlides");
                for (i = 0; i < slides.length; i++) {
                    slides[i].style.display = "none";
                }
                slideIndex++;
                if (slideIndex > slides.length) {
                    slideIndex = 1;
                }
                slides[slideIndex - 1].style.display = "block";
                setTimeout(showSlides, 2000); // Change image every 2 seconds
            }
        </script>
    </body>
</html>
