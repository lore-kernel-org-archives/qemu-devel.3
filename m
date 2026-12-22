Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9F4606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=SGvJn0NV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfobZ-0005E3-54; Mon, 21 Dec 2026 20:23:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobS-00058N-82
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:46 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobP-0000Jl-43
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:45 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-89d3a4c9fe6so34722b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 17:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902621; x=1798507421; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TIb2GTcwRVj+/huMmXhDtKAzX6Acp7sJK+Ccr9/lSRQ=;
 b=SGvJn0NVePFPKRW+lvGORgYe/t0mH0WhK9LLAobQvgLSw8PlVuQA2DjnN6nppmS2dR
 BVr3hMOlFBXMK3KaOHGfLJAm2bjhNEP2MGRpfQHW2wC6KLmsQAZRKA/jDSGYczaPiuyj
 VHFmDs8HrYqalRu6o1dXHw3PrdQZYawzuUdvskoc0gqft67TMQ6QEJzLkpw5P/5FiMgx
 TxsPIdgV2zUZ5Kr43i6uYQ/AU7p0qt4c/vMBvx2MvRa54tJmin5/uaG+XQaXeDEhJ26M
 mH4+m47jtBxgX0klHPnQAoT6WMjhhmjbA6fH+WfPlIahG1PqnRoiWFDWjIXgpz+F0Pwo
 ZYZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902621; x=1798507421;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TIb2GTcwRVj+/huMmXhDtKAzX6Acp7sJK+Ccr9/lSRQ=;
 b=NeIFGtkf9ptDYxn8xbmGsToqTrtn3LFKwSw7mDeAm2uZVJtub0gUIbT+UubPfbQsAf
 cqnJspkhDaA8i/tNZdociaEbEUmSI5yrxVUI4o8OSPbGslbgaN0uwD7gg4H8ZLPUUsCw
 UsJXdobO1h/JKGDfZxgwbbZjpBA++xnO2Zztj4jRvnc0qwCScM3k39AauLfadNs3K+U4
 YIX7n/nu7mRskUVBeD+w7XcU9FQccQPlIZD4kQ89owlELLePijkEcAX7wQgYUK56jkIx
 +zuOVe7126y1Gr1nIiDn3uNYsB4E2fevfGlI+C65UT/WUiIgB1U5L3yVzivaJ2ib+7eW
 E2Eg==
X-Gm-Message-State: AB4q+uEBlq+lnblny8GzAumEtUyUdC/GBUYT4NzQ2hsg5y/KKuFwyBgq
 q48QwrSGsfve3yT1zZMjYn8Gygy3FB6l7zSj8dqCCmO9fYC7UgWL/sXm7Nr2W6tmwzy4XhBqFTh
 UuPFLtKU=
X-Gm-Gg: AZFdTZfGS5eJILchuRca/VplAPYKMj1RelXzegUxGTO8AxMtmbQ7jjdEeaPkhbFR45d
 1C7+mo4mrCBKWvjF6DVmvtsyYq+irqAKscb4rMWj2pQfiP1/cykIatGjUdKeuR2B1gHvQD6Aska
 Z/snxJSuyUmTKWLkKXNNGFyf4NTt1uA3uyfaD+OJ3jAa0b7VV9W93or1zC0rwkHWLfW6DbbvRms
 yoiRpO64f54FFo++RXIOKo3VnfZMUQWNdyEFzzIYu2DAK1oI5mFkw328hLI0t0rRUwZDzPzes5+
 uoThd3U8Pq0HCtRYDO71az8CwNiHMenuaIw8oJpjammwEYD+hAVkm+IqbW0JARAGPOYI1mWTRPS
 +h8ZqD2U1NsKQpndBxdis6DS1Ll3uSLy4nxHL1BHd0xMMK9cZaq7U2daBNs8Xq7uH8pq016PJWB
 OOqEHYAF1r7lYkR7mxTfYepl/qJ7xhLe8RiCQjg0u1f7VFBkjIOWRUBhSitwuREQgYXYb9Fwal6
 pePEEHHAzoaUdCnTlcztZ0hMIVJC339EoCk+eRXCj1ULLu1vKe9ZHpUebcF3H5UxcMbePSFD6t4
 KzsoHOJbfu4NlQ3SfRAwjmVvDZetA3nB7b0OHxWaYdeOvlopDHAhEHD87BKHrLBV8zMFreWwK9t
 49zoWSZKq2qg=
X-Received: by 2002:a17:90b:4b0d:b0:3bb:885b:cdde with SMTP id
 98e67ed59e1d1-3bbbb459400mr897179a91.4.1797902621427; 
 Mon, 21 Dec 2026 17:23:41 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:41 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Hanna Reitz <hreitz@redhat.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 qemu-riscv@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH 4/9] hw/block/m25p80: Add Macronix MX25L12833F flash
Date: Tue, 22 Dec 2026 11:22:56 +1000
Message-ID: <20261222012301.201324-5-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=portias@tenstorrent.com; helo=mail-pf1-x42c.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MX25L12833F and MX25L12805D use the same JEDEC ID (0xc22018) but
have different part names. Both are 16MiB devices, but the MX25L12833F
also accepts 4K sector erases and 32K block erases [1].

Add the MX25L12833F which is used on the Atlantis evaluation board.

[1] https://www.macronix.com/Lists/Datasheet/Attachments/9273/MX25L12833F,%203V,%20128Mb,%20v1.1.pdf

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 hw/block/m25p80.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 962c5b35e7..e147bd23e7 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -237,6 +237,7 @@ static const FlashPartInfo known_devices[] = {
     { INFO("mx25l3205d",  0xc22016,      0,  64 << 10,  64, 0) },
     { INFO("mx25l6405d",  0xc22017,      0,  64 << 10, 128, 0) },
     { INFO("mx25l12805d", 0xc22018,      0,  64 << 10, 256, 0) },
+    { INFO("mx25l12833f", 0xc22018,      0,  64 << 10, 256, ER_4K | ER_32K) },
     { INFO("mx25l12855e", 0xc22618,      0,  64 << 10, 256, 0) },
     { INFO6("mx25l25635e", 0xc22019,     0xc22019,  64 << 10, 512,
             ER_4K | ER_32K), .sfdp_read = m25p80_sfdp_mx25l25635e },
-- 
2.43.0


