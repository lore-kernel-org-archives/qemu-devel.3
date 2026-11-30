Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4338606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueCKXIfv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXxAa-0003zS-K9; Mon, 30 Nov 2026 03:55:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAL-0003yR-BW
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:18 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAJ-0001CP-Pq
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:17 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cdd9d0c9bbdso5912012a12.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 00:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796028914; x=1796633714; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gCGJWjxhKGGY9U8ONQW7odp0Ro3Bo4CgHJOpIMbe6vc=;
 b=ueCKXIfv/ArTYqnACv67L1U1HaE3Fh5kTfHB1hyJf/Zl0EqGhnIEjFs0CYffdSHHal
 cA12aA0e2bP16HY1hsgIZnKDMAT8qEnxFwI3Go4IlVhKdoP788DJR1o1RcogPs1Sg+FN
 U+PAbK17gaf939cLDb+N4JkmsToTuyvEpYTrIuAMlbf6CEl4M2qyugBUX7D5iz47p1HS
 9FmfhVrw8qvdxr5GVGgqH1c8tQV9BvhaFRFajSSyok6uRaY0vogLX2Q87Ox2SVMie3de
 tQrTSb2R1cyLJDWRA8TKPwxnEEnWUnwQQcRo6+W8Rdo4b3lgTmjqvmSQaBU8XW948vmf
 9FIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028914; x=1796633714;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gCGJWjxhKGGY9U8ONQW7odp0Ro3Bo4CgHJOpIMbe6vc=;
 b=vPRJeA/b/QnE61fv3V2256FAHSAq3RqLTl42eTVTSDs212zUQYSzutsuCCI8HzYRlN
 PFJDJk7Di5ahqN0wI1zvrkPaRvsO8e8dQV+kusx7HEpZsHZf7ELxWvi0DTiOj45IuNx/
 Ba6fgtr2O6Ti3gxi3db/g1iGvS77dC+KWnSSW0TXs932ewCNZ4J6ZKxqG6M1UnvjkLX1
 kPCqwI6tOgieqiFJZ8kXHSfAhAGiWlzTv4YyAX2ZItxSA1e4ibWWAyKBdIB8vyWOKwGA
 k8OIRQMuEp9c7KPeVcnHjzK4ESIe3DRZwfusTDHA48HXaRBAJM8yzLtHfCXPP/jGL2Ax
 1Xgg==
X-Gm-Message-State: APuU4Z++iXPPuQ9jfmpGyXbJ25+UnpTPrWBAse6Qc/r/06/58bOcjoHa
 PGgeokeMlcIgFIsc6ZE+ia7RUliySgEeOlnObwplWzLKssZ8g/Y0XF5C
X-Gm-Gg: AZFdTZfud8skC01EEC1TGZ0nVs/WFgogBrjvqBZWTNRnLrB2wGHUla7RSsE3a0LBNYb
 WznF6WLQjVDGefQM2peaLkoz49sDU0BpUcIP8/rwteD/jFwYim3lpaOuXHI7vl/q8Nw5uYPB/oH
 5Tb/zHjvc5DOYZ+fNrqDmZuJWAMlf2bs+n1bplWtMEjkzS0lh81MCokxCohHQjtyASsrOxwxbTd
 Zn2dFQZehBP7g6F7k8Dt+sF5sq2u/gpRQ54UMHJWI3it3QKa7g2ssKtGhwerPH5OA2AOucDGlAc
 t3NTOh5ZoRgft6F4MtxnT7rfqtBkPKAhxe3/6aMXWaVHgpEEeu/14PNzWHC8nF+MFGRruUoypOG
 NI1LRoCepOpO2Q5zVZL3Mkkk29XAAZGTXNCrSbZUN/7cY9MySfoR4q2LvpBv6mNsFhBN1THShlN
 alrdMifXhS650YKS32gAZyoiRmSvCV0q8/f9DvOeBsbAbRGIQt2U4zd0X/q75skFRgz+CpCUvu6
 6wjurvkhCtdClJaUWEvHywklQfFWQEmPTpnaYDPTpgF5oXeYJvj21GvGWpaIH6cuP4i/yJ5CxVn
 SNeT23pDxP7+8sTIrvgqBovcRePwvvykz7hVXqmyOtmMYHPZVWUD10bIIArxQvHvjf/Ldbv2M3m
 53IA+x3YL/2rjCLWR7KYir7sOPvp2FC0=
X-Received: by 2002:a17:90b:17cd:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b41c8fe3d1mr34564828a91.19.1796028914212; 
 Mon, 30 Nov 2026 00:55:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b776a14sm23967894a91.2.2026.11.30.00.55.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:55:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 08:55:02 +0000
Subject: [PATCH 1/4] hw/net/net_rx_pkt: Use g_new()/g_new0() instead of
 g_malloc()/g_malloc0()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-hw-net-g-new-v1-1-8dfb4ed69875@gmail.com>
References: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
In-Reply-To: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Jiri Pirko <jiri@resnulli.us>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x534.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace g_malloc0(sizeof *p) and g_malloc(sizeof(*pkt->vec) * n) with
typed g_new0() and g_new() allocations.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/net_rx_pkt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/net/net_rx_pkt.c b/hw/net/net_rx_pkt.c
index 110496e..6dc7d0a 100644
--- a/hw/net/net_rx_pkt.c
+++ b/hw/net/net_rx_pkt.c
@@ -51,7 +51,7 @@ struct NetRxPkt {
 
 void net_rx_pkt_init(struct NetRxPkt **pkt)
 {
-    struct NetRxPkt *p = g_malloc0(sizeof *p);
+    struct NetRxPkt *p = g_new0(struct NetRxPkt, 1);
     p->vec = NULL;
     p->vec_len_total = 0;
     *pkt = p;
@@ -78,7 +78,7 @@ net_rx_pkt_iovec_realloc(struct NetRxPkt *pkt,
 {
     if (pkt->vec_len_total < new_iov_len) {
         g_free(pkt->vec);
-        pkt->vec = g_malloc(sizeof(*pkt->vec) * new_iov_len);
+        pkt->vec = g_new(struct iovec, new_iov_len);
         pkt->vec_len_total = new_iov_len;
     }
 }

-- 
2.53.0


