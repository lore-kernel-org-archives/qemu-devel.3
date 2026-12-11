Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41742606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alexrp.com header.i=@alexrp.com header.a=rsa-sha256 header.s=fm1 header.b=np9IkTJR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XUPlIXeS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbuZP-0007Xr-L7; Fri, 11 Dec 2026 01:57:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xbuZL-0007XA-Rv
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:57:27 -0500
Received: from fout-b5-smtp.messagingengine.com ([202.12.124.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xbuZK-0003Iq-FE
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:57:27 -0500
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfout.stl.internal (Postfix) with ESMTP id E6C4D1D0023F
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 01:57:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-05.internal (MEProxy); Fri, 11 Dec 2026 01:57:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alexrp.com; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796972244;
 x=1797058644; bh=omej7zdwgGNNAUQYvKHDFXmql8Pd2EdyrTQsKIq6wHw=; b=
 np9IkTJRfUztzLnZG4kHFQBxxTvo3R01fQb0SsYE9HsW+ZhEmtsn5+EDot9bMojA
 7Fbn0YaUHYIMJ3TtaO8Cx3H/UBynS2hXMRJxOvDtszJnVZfXjWfLi603MJnjZtAF
 QJXY4YJVPJO1ySali4r0sY2IS19BkQRyVzEWnRgfCgrL9DLkqkBj83AglUgeDMfX
 RSSxYpKjegbxtrZOmkvEJkxCRewohb5mZvjfhK17WCTy3I9LosjCd91dEfxdqgIV
 aRsHpcXjVQrilnDQUzKC4wWFkQEUFAS/V0lZI/gbSFvIxmnHisZOi8RltVQ2Il82
 HxEJ0QrYi6qAGmxlnKafGw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796972244; x=
 1797058644; bh=omej7zdwgGNNAUQYvKHDFXmql8Pd2EdyrTQsKIq6wHw=; b=X
 UPlIXeSxIACSWoNy6YQqDbSfwEp7MQQYXAK09s1eCQuR1jAP9Dhd4Bg3Jl+7YW56
 4Scm+Qn0QGHg/GWOj2jOKms2q5g1Uqgv9ppIk3C0BSNnHi54XEvRDPbgy4ZkZd13
 ULkSfF8LinQ/s/Z/tl9BnSQY93wLunCXmgd2qR3bwf3FXuu8cPxDQZ0Cq0CdHCGk
 rylGbw91aFERG9nUIu/HsQ94fcMoqHlQV1rRuMnHcUdCKJ0ulQDDY4cLJZZ2oLEF
 N0CmPZKHALy4VynxD5Xdc7208UfROVzM81eef9B7aeEMUqMGumXoMCLpAPseDkEN
 nEddxkwLo8d0M9a7Hd76Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alexrp.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796972244; d=alexrp.com;
 mf=PGFsZXhAYWxleHJwLmNvbT4=;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:rrQdIroHv3Ez7U2g17AkCHHBmIz9KZ1iYTLC4oNPcEV3aTj
 t19MnFEK/Fxf64skAqr2aL0ekM2ftMaXXXzCOgBlrxERgW1b/Nh/4KTVHDGZfOr/
 3XXchaiFjITjTfRgxKIEjroy4UcOuzfz70n0P2vAZGCIBTF5kUDlcQ7FebmXgUkO
 8GZxRd5VFSvBr21gWQoayV/KM09jSfx9cIJtgHvsc+yEi34Fz/zJf74Doexgu2O/
 +jCIDILKxKqUGDUZeFCuxvtakOKMzckAB/RLCSSqzJtiuYe1t39Yu89PgHbVaVic
 JUZEBTTrh5wJf8QCR42AmvTM7oROR8eWCcNNXVA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:OHfrGAllnUYEXx6sBESszIUWBq0MofCKF1R/myIohFc=:Z75aAU8SA6xlzNzGB2XXTsGPCfaNiSFewaSpRABV+Fc=;
X-ME-Sender: <xms:1J4ba5IEe1bjnwYC4w1zoQU3pPTjzpPvPNNpoIyKvtVmNZMG722Vwg>
 <xme:1J4ba8AEQUbUx8Se0jeNYNMqpOGEW5zGqPfeRNP6iZ_JkkYZQDl2uSyc7z5fpwLlu
 8ycyqbXhb3g9TDHjQIPIskIHmNZHQjDjvKDhgzGfIQ7b1TiDD-rbFepPg>
X-ME-Received: <xmr:1J4ba6AYBtjIarzEGEhw4pLz1wM80bOS8-A2T1Y2WfgtrNSeHAfEwYqOP5PNGiKseqY>
X-ME-Proxy-Cause: dmFkZTEhcdWiyJxC3gc+Lu4oLJ5MAITdcCF5wuOFE2exoUnFQ7CLz6TDnEgH37y/rVHA63
 SIpSXhNDK1u5FwMxKe1O2yRBLQPSpmwbvS5+bfp4oVdOzIQtajJT4qntliXG3MgdeVzTtD
 qMiGADm0y0JYJR5DBCsvWYqaFjg3/dakITkPKgEUP/v5zRJBxBgrQ25oNXyi9n8eXzbset
 BaF56jbkmVdvX19idIR1fwiUU3ieXz8Illr3M9w3s3IpT2XQs39BJHe6tNyn9RNcl12X3i
 EPHN3lhK0/HLasOf5Gj82rVvn8CYYG1WmM/tesDSIAg8ECtbfVACzYO7oZpJqvE1MgmRTr
 tv5FYL9eJEyisoI0ZUzzfj9ep/OLoRRbTeK4uKGyauH75QlzgcBsYAUNO0SXEF1bVRQcGt
 XgtP9Bvr1XtKwS+lxzMaxZuhyKuoXD/dqAqc9PtPDjM+HESNUJ1nxWd4iS8jNdm5ovA1W9
 nYk2I5XHpL9PucIf6V1BWJKTXtnpXKANlnI4lvt+n+DZnFPmRxhZ76lW6RpJi1UG429j5t
 4JwOoKDVdlU/aKtwLpz+rCaSgVfd8dmcF3XuqcZUyqIm28MDAASBUVQJwowbgr66JmYv8f
 YcQfZZiJGkpaqpTRJOQZ4ziDvs6WFNKWDRI96Mwa0HG/5VCyrVEcjbfroyeA
X-ME-Proxy: <xmx:1J4ba2Bm2W2Az0TClRg8bEzVBgk8VWwK0k6hqYke8o1fioJ5EkejYQ>
 <xmx:1J4ba9qTIO2yA6AYSF9hAt4zDEdzCqsOZf04Gr4Mp9SPjgdnSNWjng>
 <xmx:1J4ba4kpqZgHQxYPEXLD2mbFokEJ0O3_jhUNixt-vwIhVnvMRBwLCg>
 <xmx:1J4ba1wN3WmpvKR1Bqnn6cXJc7KQw9ozC_hlkTyCJJsXM7uH6awuqA>
 <xmx:1J4ba48PochmPZbHJmdWg3d4v7u3Y3pwidVYrVagPfBw8t-kxhoW94Hm>
Feedback-ID: i799648cc:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 01:57:23 -0500 (EST)
From: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH v2 1/2] linux-user/mmap: reject writable MAP_SHARED_VALIDATE
 fragments
Date: Fri, 11 Dec 2026 07:57:06 +0100
Message-ID: <20261211065707.472451-2-alex@alexrp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211065707.472451-1-alex@alexrp.com>
References: <20261211065707.472451-1-alex@alexrp.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The old check here failed to catch MAP_SHARED_VALIDATE.

Signed-off-by: Alex Rønne Petersen <alex@alexrp.com>
---
 linux-user/mmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index cc0c2ee6c2..4e3e360ede 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -347,7 +347,7 @@ static bool mmap_frag(abi_ulong real_start, abi_ulong start, abi_ulong last,
     int host_prot_old, host_prot_new;
 
     if (!(flags & MAP_ANONYMOUS)
-        && (flags & MAP_TYPE) == MAP_SHARED
+        && (flags & MAP_TYPE) != MAP_PRIVATE
         && (prot & PROT_WRITE)) {
         /*
          * msync() won't work with the partial page, so we return an
-- 
2.53.0


