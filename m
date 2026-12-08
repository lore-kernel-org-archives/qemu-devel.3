Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C01606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alexrp.com header.i=@alexrp.com header.a=rsa-sha256 header.s=fm1 header.b=ddkiKBaS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F+TEigMP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxyU-0000zX-3q; Tue, 08 Dec 2026 11:23:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xaxyR-0000zO-0Y
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:23:27 -0500
Received: from fhigh-b7-smtp.messagingengine.com ([202.12.124.158])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xaxyP-0007mT-9J
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:23:26 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 003817A01C4
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 11:23:23 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 11:23:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alexrp.com; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796747003;
 x=1796833403; bh=omej7zdwgGNNAUQYvKHDFXmql8Pd2EdyrTQsKIq6wHw=; b=
 ddkiKBaSiabLPemvlUFT7MI+p9cMrEYlNH8dQFMm9PBWqCFH6s7IEkvUGJB0QnfL
 Z5F0L8uCrLxMTkVaKgwt2XHYYA+edDfMf77VyyQdv/yunyg9/ChWbRDSJQyLF/3K
 ffUSzqFD0y9T8QoK2nPsfjnxPZmhRncIGCXuIfOPYhmtcFcwrgaLLTBhGMZ45Cpz
 dCY54NYQymM9d6EaNgRcSpwYQqFxEa5UDzS2GI7tx+80tbBKH6IXBaQ7V7z/xvmR
 DOWNMjX8si50jAsmO1z/RTYO50DzASH7dQh5xomX7P8J6+ENq/Fmpgmg1f7Fp5lS
 qx/gI3QKwKPNFIvxMap/gg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796747003; x=
 1796833403; bh=omej7zdwgGNNAUQYvKHDFXmql8Pd2EdyrTQsKIq6wHw=; b=F
 +TEigMPx0gX4vKamJkYvDU5a3RPNAnaRsp7+/sTfSiA8HPx7ltzRwNoPmPIv8Vh8
 1KXAuHWfENepdc/h2brDSNfscVYgVknb58ioAUfjEntjjsbgOQ/4S9YlG1rglns7
 umcs3WRLU14DaT5oxUOmcomebb/WPDOHOh2krcVdKKXRyIHsHV7iUxBxAbhC3/8m
 SbN/lpZrsYhxUED9RN1uw+KC7yiCVqDNEc7RljYsZoL8AzJvKwHJ5zp8D+lfMPWC
 vpOc0x0dRf2gpaZfcJRMHFCU5dHa8+cdIyg0cE7NeWq4GoVD3Ypx795FNPYsFf8l
 JNoz0Ncz68r+cf/oIYIgw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alexrp.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796747003; d=alexrp.com;
 mf=PGFsZXhAYWxleHJwLmNvbT4=;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:EQMkyv+lRqGU/qP1Yg8YwmaFAuBCGyAw4g0cozESzbLzdHQ
 OjrJqpk+sE7YxidqBrKON5NJQfM8zddoKusLNoLFUJsuci3svNfvy02nHh9dq9bL
 Ies40U+XppflvCoZVVhnmPgeKy3BpN+2XKOeQ3XUg4TYgPSHq0Qwfb+V+tiCQNnL
 hSGaQsQOksMSVTk4hGxTst4QuJUiTje8X+cVKkG2bUlfpZ0WLjFy2XWCXtcfv2ga
 MYldurLhunqicTXVcDfI22GXPxXL4ToA/1Gl1wZ6cF0DbLHoKqj2/lMTeTRZgaJu
 wrVkwdll7DtLtuNPQuRblXCwJa57AK+YxmA/rrw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:UGD6iHB8so4UPhiNZY1R6z2h3K+x6cQf6PG1oyMQBJM=:Z75aAU8SA6xlzNzGB2XXTsGPCfaNiSFewaSpRABV+Fc=;
X-ME-Sender: <xms:-y4Ya9cZhEKNTaCZWTopQYUkpX45SkYfieGxnuwhfahdBXJ6c31Skw>
 <xme:-y4YayER12CwOhbIYECB-f8bcrDlmxxkkRwm5zvrzolUlEgtaAXic9tlwCH_FrMYY
 n5yHq1QIdKz9bYASPFUe_JGzdvwBj5WrZUrNE8jul9mSZSoeyrE9mcy>
X-ME-Received: <xmr:-y4Ya-2DdID9wejJxdBzqiqBSC4COxQ7ofKCbSH8Ow34UvoOoV1oKbaP99UNhDYDoEw>
X-ME-Proxy-Cause: dmFkZTESFhUYgJ9J0D4qtoiSSFG7NFs1hIOlNqSAIMphiITnVqHlIhCVGV4y2IbIHt+Scn
 voKQmbo2Z+JOhvprkgIfV0mSasJB1M+0KjQF0WM5GA0uGvF0X20Hm/gxm/yyusVv1rnffG
 4sPG0IYC5I8U+R9zGN39WqJIPr0oB3+fO3XHwdFfizF3ZWtMeF4XqmPK1s9aKF1on9Plmy
 FKtvWAi7M+UY+dGH9JMv8kcTlyWN5OOolbmGiBfg8g4pOG0kQ1zDEJcpZGYpRaIb1L3mXX
 ndrkdc3i3vghC28zPwXDCVh9q+4aUHYi35RlcWk0nzk4U/oQnjJhxd58fU8S7tblbOHRiL
 zeZmy8Mo1GtSUG1GkkUvUKFrkcR7HPorpNvzZ+ZcPs0OTLUQExxgkMgqvIOMJThV0r3Pl+
 1wdiSHayHMq3L+6pzYl1FHhRHVLf4Fd0WeFCEN1iAarSvKc0xQYpwHTFrz7BW3lokbsvbR
 v6gUGRhPuFXF0Xe3sdcKqpvaIMhO+530IJ91VDNGpHAO+CGEHxpnICqkLmURJRDNpyzDWs
 tnd5HUjj2HDQhwBM3J/fJyzzVOmMXLlhYdgaTMULlzLuT465DlCR8Ps72Nbj6CJpmcwdm3
 fLkiDu7mnD9pMxswT/HmZsnZqumdZYpIrxmngQpAbI4+Xij2pYAEa479Tthw
X-ME-Proxy: <xmx:-y4YaylEQAoPmqXBDAB9DJcLMTwir6qXEB7UBlzGZXScFCF31WpAHQ>
 <xmx:-y4Ya2-Ye7MGDLkpU1uePpVSx1TpkAiv9ekVf_1bSTlW2xZyzX8aag>
 <xmx:-y4Ya_r640I4QPAVYGkRfJz6v3jVHrwFWBvhsQIllECOH0jdw7PO6g>
 <xmx:-y4Ya3nAP88pc1JwfEIhRmpwSGhvlW8FWbMb4acCuIszy0PvfYn4wQ>
 <xmx:-y4Ya71yi8U2nD0FqF-s-8J8kk1aA29dX-0tnXRKLvE9APz6EOBOUxkI>
Feedback-ID: i799648cc:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 11:23:22 -0500 (EST)
From: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH v1 1/2] linux-user/mmap: reject writable MAP_SHARED_VALIDATE
 fragments
Date: Tue,  8 Dec 2026 17:22:36 +0100
Message-ID: <20261208162237.307061-2-alex@alexrp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208162237.307061-1-alex@alexrp.com>
References: <20261208162237.307061-1-alex@alexrp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.12.124.158; envelope-from=alex@alexrp.com;
 helo=fhigh-b7-smtp.messagingengine.com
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


