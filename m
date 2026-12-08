Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39529606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alexrp.com header.i=@alexrp.com header.a=rsa-sha256 header.s=fm1 header.b=uMm1Qq+p;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ykDKQl/P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxyM-0000z1-Fq; Tue, 08 Dec 2026 11:23:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xaxyL-0000ys-FR
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:23:21 -0500
Received: from fout-b6-smtp.messagingengine.com ([202.12.124.149])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xaxyJ-0007Js-TS
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:23:21 -0500
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.stl.internal (Postfix) with ESMTP id 166F21D000C9
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 11:23:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 11:23:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alexrp.com; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:message-id:mime-version:reply-to
 :subject:subject:to:to; s=fm1; t=1796746996; x=1796833396; bh=Cz
 n45t5U+CZbO/ECasrBS7EJFAAOCfWBy4AulZeHEhg=; b=uMm1Qq+peWFo6B7L66
 JXHpJnc/Q8feewb44zlpLPUfNEuM0xxw6tqsSLG4BBFriXlk/s/oVRPw+ETZ60It
 j5BxNvCz+er36s3c7ssDeAg2PXA0wCSSGHbmbpiTIx95e+MceV29TPrfOafCv8Cq
 5uzo8PSbBqc0Dt8B12/VqUZrR4GcfAVm3O3agLVfy4pnj4CkKZi9kLIdkc+nLdL4
 ocsNPBKuataYjTvhcJCcv8Q3a6EIxShQwZNmgYt4t5vf+e7a4JlmKTCN35m+yvSj
 3dLdwQYMz778izK9rhmxvlzIMMsbNPsI/vi2rStdyVrLf61tIYviSnV0n59Eusni
 C90w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1796746996; x=1796833396; bh=Czn45t5U+CZbO/ECasrBS7EJFAAO
 CfWBy4AulZeHEhg=; b=ykDKQl/PctPhkRq7GvWHxNKNdmsDW01iJY1VG0xMyN/J
 5rWMhYY659E02nBhUArmvbqNeygi2j4l2bBauaRDjE6bP1fXtoez13RgHo8RqCrZ
 ubK7vS+BMwi3HDdrbVeVwNbHZ414bDkAdFaFLB9t5E22pz0Ho3zZR7vsApDu1POV
 snf9bHpPV7kx80lUo5sbVTyNciItU1hJU7hmbsWcy1qGxFrrKM6sAzb6AOSAIzEM
 f0q+7Rp0CXuB+HxlSI9p23wH3hyH6ft1gbPcyDOFOcPI5mp6JCFhN9t+YUVf8Hr1
 zx2z7qSVXM6ZfYcoGSPm0KFHBvu2Iy+wwwsjfHTZqw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alexrp.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796746996; d=alexrp.com;
 mf=PGFsZXhAYWxleHJwLmNvbT4=;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:wPyJUMbN7Ei84Tzdi95vXzGw2ZPu3GhoEK3rp2bCk9okhCS
 INyuXqBRLw3UjAKpZ6YxQOkpoggzMfxXFSdq7ComNO1WWZVPrxSGW4SPkjrfXxcs
 IfYKfwt4fWCMncRczw15H/JqPgkaNqY7+S7FxV1hCdX40XCxhlUz40CJ3hjNtfU/
 X+WWNjJ26Ln1aguQC/x2K/J7j/g4dHTFlbwPGulEdw79+D9Vnd14uRfIjyTsID3i
 AvLSbhuGDBI7Zje7I4ICa67DHNnnWn49+Di6K4dt3QJMISsMLfYoq6yWTRMNhlh9
 KVMeEMMyi5rUWrh9XFptCTzWfSAKSmc+YH6Ui2Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:v8mqGlSTWZ95ylkr0OYougrM1+LQfVHYXCun0dJpp1Q=:OsZC9+AxOwR98CcFNY/XTLs76CJ/Q2lPEck9MP/L3P8=;
X-ME-Sender: <xms:9C4Ya2FAIlUT8e9ok1O5cOOmBS-Mn9fmtBS0Qb--Tn2gmfJK_JNCTQ>
 <xme:9C4Yazp8gz6K8tUqctYFMloGzrot-cE2XwjlZmWtZBehH1bULFPLRATXBJsi0GfU-
 Ya93K0y66xieV38QjFGpJ0CsyLInVFRZjmMUBxruXVtCyU9WUMnveOn>
X-ME-Received: <xmr:9C4Yay4KD6ABceHs0p1dEAue2GIXFnOui-FVjg-pJt8YS08vbRSeuXrAQZLGWl6V6VQ>
X-ME-Proxy-Cause: dmFkZTFauHQZVLf98Ri0IWaWjmY9d3u2qBcvYFzxHdy+mK+rftIt5vVgF+8RtFYMw+g95x
 1PaMwUgQ4H6AZwgI+y+605qmhErZssH1e3F4U+0WBJJOgAMc5eOoHpkB0rUZX6UYAC7GuQ
 8bjl4kGczoXKsSpErU/n94g0ulsthTMByNa4Py6mky8IgKVjKwN+Q1Brysj4jwTRxs0aez
 K3ILEtiNbTZgGsUY+yumdNGvkH+O0c/L4xHgLULvwrg0ZVK/UbT9dNS0L+ur7YTq0fVpee
 /vaSkDMDqODeTXsLSR/OeRt5iNxfYMed5dgK5V/wp5KWnf8tGMbYTzkmQo4G3ASuJyWHTg
 XNcUSGwpcw8MRYk/UTktx2Rtu4sZgeX3RloJ41MXw2zvgEzhWaP4K97qVPv1T4ZT4LuVxu
 0gRgKLrlxj0SN6w8y7yUiMAvNNEe6LY6w+o/vsVOh/RiWmtKQNYfSHFnXk2w9M9rhccH7q
 gp3CmuwcYGJw7nk0m3Owu6xeEXYAnIuCTtyd+Bb8bHzSFythEtyqORgsnu3XT9oYBs1Wak
 HMc8BmLhfkCLBqP0NGmx55lc0GssQQn6+r+1QW5ogksWY7+5NqDUTID+Q4VB1flQ1rnhJZ
 cQS+Jn5H3vu4n3bq898MRMjc5s3vVvxoIB7ld8ZuuUa2/lwA1oLanfjrU2Jg
X-ME-Proxy: <xmx:9C4Yax5JiMgyy_FeDH35yiuP4uUii3beNzS8k6yjHeFNJaYN_2hLZA>
 <xmx:9C4Ya_ELqXNUxPRaOpj5Yihbwfxi1dMa37kSfZ8CiA2onzwtFzPj5w>
 <xmx:9C4Ya6Tkukd5vKpfdRB15qNxgGcf1vbeGYRmhIWvasBILVhl6Ztljg>
 <xmx:9C4Ya4sv9VzI5hlAGYEw4cdob7ex15D5OkeCghuBO-1VqIa1pT4vbQ>
 <xmx:9C4Ya9Z6-sx5OVBTHrgosgcX1YvYy_Whl0ocBrFRoLlc_GWdeGB-Ibnd>
Feedback-ID: i799648cc:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 11:23:16 -0500 (EST)
From: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>
Subject: [PATCH v1 0/2] linux-user/mmap: fix a few MAP_SHARED_VALIDATE +
 mismatched page size bugs
Date: Tue,  8 Dec 2026 17:22:35 +0100
Message-ID: <20261208162237.307061-1-alex@alexrp.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.12.124.149; envelope-from=alex@alexrp.com;
 helo=fout-b6-smtp.messagingengine.com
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

Alex Rønne Petersen (2):
  linux-user/mmap: reject writable MAP_SHARED_VALIDATE fragments
  linux-user/mmap: fix MAP_SHARED_VALIDATE for guest page size != host
    page size

 linux-user/mmap.c | 36 +++++++++++++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 5 deletions(-)

-- 
2.53.0


