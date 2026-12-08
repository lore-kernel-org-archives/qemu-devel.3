Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5328606A689
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 01:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=petrosky.io header.i=@petrosky.io header.a=rsa-sha256 header.s=default header.b=jDbKo62/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xak06-0008TW-7J; Mon, 07 Dec 2026 20:28:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <admin@petrosky.io>) id 1xaikY-0001bQ-SR
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:08:08 -0500
Received: from out-zbxj-a89.jellyfish.systems ([198.54.127.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <admin@petrosky.io>) id 1xaikU-0004no-IM
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:08:04 -0500
Received: from mailcore-7985cfc6f6-87nzr (unknown [172.29.125.144])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp.privateemail.com (Postfix) with ESMTPSA id 4jjznD5PZtz6tkL
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=petrosky.io;
 s=default; t=1796688464;
 bh=Ev2Vhd8ZSGRJCu0bCCKSIobzL/zNNxgn6Ww5LIxycO0=;
 h=From:Date:Subject:To:From;
 b=jDbKo62/A42UQiHQDcrrsxWX2Ss29yDWfRimKVWIuItdZeOGqDA1oBQVf6VjfFkAy
 OhtqXHERIopnu1++JlZRNNkDoxbpxuSeoP5PnRomcDyoz3XAs8+XTfvVLLcvOexpah
 PfIY7I3MfT/NbwbG0SFcSStaEVnC6LH/ZHN0wnkEQfoarB1RV7DkvoG1t3V3Y4mhoO
 4MnH9GWp+1by0yVl8Q0z1vXtKbBUJ1NgxF6F0YXlgfUfo8Bm1l5tWKFb+tVVTEV3gr
 NGnvWC7wFACdoeDNyb9vFjqKq+N+RNOIST360Z/y7FBxj8CB9jAFs8nizRP8nhkqmS
 CbBnw1zr0k9QQ==
From: admin <admin@petrosky.io>
Date: Tue, 08 Dec 2026 00:07:44 +0000
Subject: Offer of x86-64 compute for QEMU infrastructure (PetroSky)
Message-Id: <I0PP1XB11VU4.UKPTMOT4R0K13@mailcore-7985cfc6f6-87nzr>
To: qemu-devel@nongnu.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="=-aqi9khF7xv2bwrU7VdoIyQ=="
Received-SPF: pass client-ip=198.54.127.89; envelope-from=admin@petrosky.io;
 helo=out-zbxj-a89.jellyfish.systems
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 07 Dec 2026 20:27:59 -0500
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-aqi9khF7xv2bwrU7VdoIyQ==
Content-Type: text/plain; charset=utf-8

Hello,




Your sponsors page says to write here. We are PetroSky, a VPS hosting provider running KVM on AMD EPYC servers, with data centres in Paris and Montreal. We rely on QEMU/KVM every day and would like to give something back.




We can provide x86-64 virtual machines with root access, at no cost, for CI runners or other project infrastructure. Before proposing sizes, we would like to ask what would actually help:




Is there a need for more x86-64 capacity, or for something else (build hosts, test machines)?

If so, what sizes (cores, RAM, disk) and how many?

Who should we coordinate with?




Thank you for QEMU.




PetroSky

https://petrosky.io
--=-aqi9khF7xv2bwrU7VdoIyQ==
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><meta charset=3D"utf-8"><style>
body,
.spm-email {
    font: 400 1rem / 1.5 "Spaceship Sans", -apple-system, BlinkMacSystemFon=
t, "Segoe UI", Roboto, Helvetica, Arial, sans-serif, "Apple Color Emoji", "=
Segoe UI Emoji", "Segoe UI Symbol";
    overflow-y: hidden;
    color: var(--sds-color-text-neutral-primary, #2b2b2d);
    text-rendering: geometricprecision;
    -webkit-font-smoothing: antialiased;
    min-width: unset !important;
}

html[data-sds-mode=3D"dark"] {
    background: none !important;
}

pre {
    word-break: initial;
    white-space: pre-wrap;
}

blockquote,
.spm-email blockquote {
    margin: 16px 0 0;
    padding: 16px 0 0;
    color: var(--sds-color-text-neutral-primary, #2b2b2d);
    border-top: 1px solid var(--sds-color-border-neutral-subtle, #6f6e6f);
}

.spm-quoted-email--title,
.spm-email .spm-quoted-email--title {
    width: auto;
    display: inline-block;
    margin-bottom: 16px;
    color: var(--sds-color-text-neutral-secondary, #575860);
    font-size: .875rem;
    line-height: 1.25rem;
}

.spm-email .spm-signature-block {
    margin-top: 24px;
}

.spm-signature-block p {
    margin: 0;
}

.spm-embedded-image:not([width], [style*=3D"width"]) {
  max-inline-size: 100%;
  min-inline-size: 38px;
}

.spm-email hr,
hr {
    border: 0;
    height: 1px;
    background-color: var(--sds-color-border-inverted-minimal);
}
   =20
#iframeContentContainer {
    display: flow-root;
    width: 100%;=20
    padding-bottom: 18px;
}</style></head><body class=3D"spm-email"><div style=3D"font-family: Arial,=
 Helvetica, sans-serif; font-size: 10.5pt;">Hello,</div><div style=3D"font-=
family: Arial, Helvetica, sans-serif; font-size: 10.5pt;"><br></div><div st=
yle=3D"font-family: Arial, Helvetica, sans-serif; font-size: 10.5pt;">Your =
sponsors page says to write here. We are PetroSky, a VPS hosting provider r=
unning KVM on AMD EPYC servers, with data centres in Paris and Montreal. We=
 rely on QEMU/KVM every day and would like to give something back.</div><di=
v style=3D"font-family: Arial, Helvetica, sans-serif; font-size: 10.5pt;"><=
br></div><div style=3D"font-family: Arial, Helvetica, sans-serif; font-size=
: 10.5pt;">We can provide x86-64 virtual machines with root access, at no c=
ost, for CI runners or other project infrastructure. Before proposing sizes=
, we would like to ask what would actually help:</div><div style=3D"font-fa=
mily: Arial, Helvetica, sans-serif; font-size: 10.5pt;"><br></div><div styl=
e=3D"font-family: Arial, Helvetica, sans-serif; font-size: 10.5pt;">Is ther=
e a need for more x86-64 capacity, or for something else (build hosts, test=
 machines)?</div><div style=3D"font-family: Arial, Helvetica, sans-serif; f=
ont-size: 10.5pt;">If so, what sizes (cores, RAM, disk) and how many?</div>=
<div style=3D"font-family: Arial, Helvetica, sans-serif; font-size: 10.5pt;=
">Who should we coordinate with?</div><div style=3D"font-family: Arial, Hel=
vetica, sans-serif; font-size: 10.5pt;"><br></div><div style=3D"font-family=
: Arial, Helvetica, sans-serif; font-size: 10.5pt;">Thank you for QEMU.</di=
v><div style=3D"font-family: Arial, Helvetica, sans-serif; font-size: 10.5p=
t;"><br></div><div style=3D"font-family: Arial, Helvetica, sans-serif; font=
-size: 10.5pt;">PetroSky</div><div style=3D"font-family: Arial, Helvetica, =
sans-serif; font-size: 10.5pt;">https://petrosky.io</div></body></html>=

--=-aqi9khF7xv2bwrU7VdoIyQ==--

