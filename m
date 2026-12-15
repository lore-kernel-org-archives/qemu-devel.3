Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11E3606A32D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sasag.ch header.i=@sasag.ch header.a=rsa-sha256 header.s=key header.b=Y0iAuhvT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSnV-0006BD-KA; Tue, 15 Dec 2026 08:42:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <opensource@sasag.ch>)
 id 1xdRbC-0007vY-RF
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:25:43 -0500
Received: from mx20.shinternet.ch ([88.213.187.25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <opensource@sasag.ch>)
 id 1xdRbA-0004DA-7u
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:25:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sasag.ch; h=
 content-transfer-encoding:mime-version:x-mailer:message-id:date
 :date:subject:subject:from:from; s=key; t=1797337533; x=
 1798201534; bh=oar4fTqO18u4U1HILYOekXyiwdT7ZKdd+QVRE+GGy9k=; b=Y
 0iAuhvTJxuIryENfOQJVwe0qBribvnAu3nqq+yPzPgqbD0mnh3R5qmnaRpdRrT8S
 MT3tH+TPDscNwwg3IT1IPzKy6b983xSCXQYEZsZXp3e5tzAIup9MOLnBPgt1W7Uh
 1a3iS1MixFtpJ91vER7ofzXGx7fuY8pFf8VtFgk3kg5t0R6sxSOjnjpkkmvAiOBf
 hMwhw+X3P/AlYDvgsFrlB5Wi4jDbm6AQGrh2AU04481k867IXXo+dSsez6i9Z9Jo
 Nn3g1CuJrV5NAD67GwpVSdo7hZdPPFhv9BTEhzvfk7Wt4Y9d7emXCU1JlzDlcyu2
 mt5vRkRlu9wQpNDK6uq7Q==
From: Michael Koloff <opensource@sasag.ch>
To: marcandre.lureau@redhat.com
Cc: qemu-devel@nongnu.org
Subject: [PATCH] ui/spice: merge short unchanged gaps
Date: Tue, 15 Dec 2026 13:25:23 +0100
Message-ID: <20261215122523.1011381-1-opensource@sasag.ch>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=88.213.187.25; envelope-from=opensource@sasag.ch;
 helo=mx20.shinternet.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:42:07 -0500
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If you move a window with a lot of text, the picture jerks strongly.
It seems that it depends on the network latency: at 1 ms, there are
still about 14 images per second, at 9 ms only about 4.

As far as I understand, QEMU ends an update at every unchanged line.
For text, for example, this results in over 1000 small updates per
image. The SPICE server then waits several times per image for
confirmations from the client.

With this change, an update ends only after 16 unchanged lines. It stays
at about 25 images per second with each delay in our tests. At 9 ms,
there are 43 instead of 1109 updates per image, and about 50% less data.

The disadvantage is that a few unchanged lines are sent along.

We tested 4, 8, 16 and 32 lines. 4 is not enough, from 8 on there is no
difference.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5185
AI-used-for: code
Signed-off-by: Michael Koloff <opensource@sasag.ch>
---
 ui/spice-display.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/ui/spice-display.c b/ui/spice-display.c
index 22cd1e2..cdad5aa 100644
--- a/ui/spice-display.c
+++ b/ui/spice-display.c
@@ -194,8 +194,10 @@ static void qemu_spice_create_one_update(SimpleSpice=
Display *ssd,
 static void qemu_spice_create_update(SimpleSpiceDisplay *ssd)
 {
     static const int blksize =3D 32;
+    static const int max_gap =3D 16;
     int blocks =3D DIV_ROUND_UP(surface_width(ssd->ds), blksize);
     g_autofree int *dirty_top =3D NULL;
+    g_autofree int *dirty_end =3D g_new(int, blocks);
     int y, yoff1, yoff2, x, xoff, blk, bw;
     int bpp =3D surface_bytes_per_pixel(ssd->ds);
     uint8_t *guest, *mirror;
@@ -221,10 +223,10 @@ static void qemu_spice_create_update(SimpleSpiceDis=
play *ssd)
             if (memcmp(guest + yoff1 + xoff,
                        mirror + yoff2 + xoff,
                        bw * bpp) =3D=3D 0) {
-                if (dirty_top[blk] !=3D -1) {
+                if (dirty_top[blk] !=3D -1 && y - dirty_end[blk] >=3D ma=
x_gap) {
                     QXLRect update =3D {
                         .top    =3D dirty_top[blk],
-                        .bottom =3D y,
+                        .bottom =3D dirty_end[blk],
                         .left   =3D x,
                         .right  =3D x + bw,
                     };
@@ -235,6 +237,7 @@ static void qemu_spice_create_update(SimpleSpiceDispl=
ay *ssd)
                 if (dirty_top[blk] =3D=3D -1) {
                     dirty_top[blk] =3D y;
                 }
+                dirty_end[blk] =3D y + 1;
             }
         }
     }
@@ -245,7 +248,7 @@ static void qemu_spice_create_update(SimpleSpiceDispl=
ay *ssd)
         if (dirty_top[blk] !=3D -1) {
             QXLRect update =3D {
                 .top    =3D dirty_top[blk],
-                .bottom =3D ssd->dirty.bottom,
+                .bottom =3D dirty_end[blk],
                 .left   =3D x,
                 .right  =3D x + bw,
             };

base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
--=20
2.47.3


