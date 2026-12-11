Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772E2606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alexrp.com header.i=@alexrp.com header.a=rsa-sha256 header.s=fm1 header.b=Zq2bf+ko;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jjCcuoWi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbuZK-0007Wm-Cw; Fri, 11 Dec 2026 01:57:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xbuZG-0007WW-Cz
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:57:22 -0500
Received: from fout-b5-smtp.messagingengine.com ([202.12.124.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xbuZE-0003IU-R7
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:57:22 -0500
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.stl.internal (Postfix) with ESMTP id AE0101D00247
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 01:57:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 01:57:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alexrp.com; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:message-id:mime-version:reply-to
 :subject:subject:to:to; s=fm1; t=1796972237; x=1797058637; bh=73
 KeWpNDXMtAvabBS/GmkkKoPvAaJe2afjeeD3u3z68=; b=Zq2bf+koPPy7FSWNtV
 NmdDI1oUpXz5ld3kSazp4JmsQPxir2ElV+fjqjfeOcSS7CgNIuPnz6veaf/7s08/
 ldrtCW8ZbWnOUn5ljmqd/R1JKVSgGuMiM1NonB/Yyg1gaFglsOkxTfchAKOP48sy
 wfkjJWxsHMzbcdiA0KPHJlKykzFfsZMj/pE/KHtxyBeheNZMD6eGKVGBQFVg0euC
 bpBZcB98UgBNkhvGJ+VEvprvMsogqeLIfQ8P1MWakCFf7voGgbnoFsYBm5t/Jqbj
 DXAd98Jcj4uc64OPPC8hTwOT2InDhqG8BFQpFjCJTrTLacaUlB2VP6f7/M1aDo+7
 QDCw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1796972237; x=1797058637; bh=73KeWpNDXMtAvabBS/GmkkKoPvAa
 Je2afjeeD3u3z68=; b=jjCcuoWisk12PYyhqOB1Svfz1DUkUiOkkjV8j1+RhSx6
 6M4v87IvHLXGPnMTm79JC4MSHu0mUTSOfa4xECVCskZLGYNEYoDCO/u1+kii6iwt
 4ydZKFX5towG90fT0rvyPGFjTiZWj8NzbuH3c0MdrBBklsTEkgN4ui2Evbk2o/oF
 7fVfZJuguLil/PixdFWHYyNlC2ddZN8vvr78eCapqg3mcWTbsM10unfukI5VixWe
 uj24Q2qQvE/fIxk6pN+3l3wsfmIsNv97VtIRT5vMWWZXXipnZqn9POIGhnG4iF4o
 0MeKU9ZxsAeBD9Ks16IiFVxyUeXvs+ODvJPlwoA5sA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alexrp.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796972237; d=alexrp.com;
 mf=PGFsZXhAYWxleHJwLmNvbT4=;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:ZUPbLr6/0v2bf+ml52/KHiseMx8f1P5PdJ9DStWDvf9598C
 1QOGIJoNkjL8YpW7WXLsPoEozGF/DfwJ9AlwtP+R8WcMPSVtD5zD6O+buoYeiszJ
 bZCp9X4Hrlu4HPqyX4QNPGihvYsWW+/CFfyaEmJWY6wZSIkzknovDsHlOJUa5sFK
 8f7zZ9rZM89B9ajc0HsGwT1LbqQ6EylrSjMfHNhRZSby/SgBYVJYzj/eKPpzNiZk
 k8dbj4m4E++SjUIZgG4lIHCuINB10SNLMD0kVGpzHiMjRwxz2DiLEjGc6zHoIltO
 Ubb9etZ9C21yc2MhlanCbXYV63wnYNlyuH6YyrQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:xDV22R5Z8TGKzbvkoF61FZ4PAfPzYLq4Eeb7SHLl30U=:PiHR3n0ART+zrGSNkV6y4rKXbQeneIwjC9fVe/P8XiQ=;
X-ME-Sender: <xms:zZ4ba-Y4i0ODFilDjvDQrY4PWRZ54RF5ktGDvuAkErXSB7w4WAbllQ>
 <xme:zZ4ba9vKGIFo-SCxPKvUvB88uOtlJPjxSktX3siVPM9_631taKmjhqf0VeEQ1_2kz
 D7tFEDYrsDSvHRxsMHbb6_SfxSm0XQnBTdSVb8tg9X3A5ZBYSKKC0Gt>
X-ME-Received: <xmr:zZ4ba7sqsjhIs1TQ96WVKVZxAubKmIY3e2K5sqd0sgMCO-3rzw_wg95vNhOaFn30wLw>
X-ME-Proxy-Cause: dmFkZTEzW7bMnqHJJ8O6BiPHDKfGYGjkvZDZZdOsqAArlaAmXjfXpwgY8TedQ9e5I90mFP
 iK9OreYjrvRege92iYmeXZZICOgLe0nz+cwzIp8Ia6WmnIU9RauHCAXBp9nXjKMHu5broY
 7D7i5eghvq9gTno39wMwY7Lyj3tA1SOeVnMxRbi2j/wzV3K/WYswzq0vmughhmJ4TIkEnb
 HUlLqkmdv7xQ+gP4alje0b2gjmX1AaNlXJjsbjWIuhkHMWQFsqOXrxSItvkJFvL72t9BbH
 9oynb0s8C218IQsqXWw2U1zCcGE2lV2QPmWebqVvjZsdI5Io0F9FuRjvYu3i9uD6biQjSo
 CFTsD8CGrWfXlKUapJSKh4Zc5jP1INFHh/5dFd3DpLP3XZrmZ/YKSI/4BUsdVdjYoUH0cp
 g65NVOZ4HLcI2HI/T8+m+lcLcAFar2E8AloUu5OvIDrrnk5SVWyCBk/2KRfk8o5g5cYsD+
 cdXzi7+X7ETJl3Ot4YketyGdYvX4H6mK2ZKjQpdO2CzP2N+5nIH20ltlIVBHi5CNln0/5l
 xnSs0/LI+rQ8wtAWk0CRWEHU9IFa/mR8PwV2Y9KYNW02c2+ENBWxSl5ciKgkL3GSPtaSYD
 TE4vVh+o88RynXCJ99hGn7b283gBvUYIusABwmDmZGfOOWD1lFy1ZHqfLYAw
X-ME-Proxy: <xmx:zZ4bayfTN504guAZStoTjvKqX89Wu0cTJBizshe2NoVfnB3VcVJWrA>
 <xmx:zZ4ba8bntsZtSq_iNcrVCR3gGy8798FirX_xPYOFqIaFPAHB7N4qxQ>
 <xmx:zZ4ba1Xcfnbw6wFtG0I_QAPLmPJu15CLBni42Bk67fcL6oo9e_HZpg>
 <xmx:zZ4ba-irGiyJq5NG_VUnOIjAHKHZjM6IHYf_1GyJvTLwfAe-JkReag>
 <xmx:zZ4baxP_qoiw5nnX3Lw_wLPrJj1t2zR8eUWCzyYnMaCUgvcZyo8bhAjZ>
Feedback-ID: i799648cc:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 01:57:16 -0500 (EST)
From: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>
Subject: [PATCH v2 0/2] linux-user/mmap: fix a few MAP_SHARED_VALIDATE +
 mismatched page size bugs
Date: Fri, 11 Dec 2026 07:57:05 +0100
Message-ID: <20261211065707.472451-1-alex@alexrp.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.12.124.148; envelope-from=alex@alexrp.com;
 helo=fout-b5-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes a few bugs related to file mappings using MAP_SHARED_VALIDATE
when guest page size differs from host page size. We encountered this
problem for sparc64-linux in Zig's x86_64-linux CI.

Changes in v2:
- Use MAP_PRIVATE for anonymous stand-in mappings instead of merely
  turning MAP_SHARED_VALIDATE into MAP_SHARED.

v1: https://lore.kernel.org/qemu-devel/20261208162237.307061-1-alex@alexrp.com/

Alex Rønne Petersen (2):
  linux-user/mmap: reject writable MAP_SHARED_VALIDATE fragments
  linux-user/mmap: fix MAP_SHARED_VALIDATE for guest page size != host
    page size

 linux-user/mmap.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

-- 
2.53.0


