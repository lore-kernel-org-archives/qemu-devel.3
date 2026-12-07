Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EB2606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vaj3K8yc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaPGF-0000io-I2; Sun, 06 Dec 2026 22:19:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tnuha@proton.me>) id 1xaPG9-0000hF-JN
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 22:19:25 -0500
Received: from mail-4316.protonmail.ch ([185.70.43.16])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tnuha@proton.me>) id 1xaPG4-0005Xi-GI
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 22:19:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1796613548; x=1796872748;
 bh=jueyQc0krk9rzPHpmu/hOEa6xdB/gDJRijepgXZ+5qs=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=vaj3K8yccVCGYn0/bcAUK/iw+mSpwywJJYa8NjdnjnBxsyujT92udsVSKgNYIiqET
 9VYSsLo67nUNRTPSF/CY9uiP6RV1tRrC+TbgLPiQaZH5DAKA8lChjgJskgASX9cbSQ
 kJMwsFVcLUwZ81EXIFhD1xvHbrNkZmEKOcaTKczXR3O3XxTbwbQsh29JYmoyYdZ3or
 h8SvLewN8fwhzJ/TUp985cNzpNSsCq/gs8Dxo1h6gLzfV424uUNFTNPGd/aHq2Yx/z
 klzjCkyLZmnVbsnNH6B74+WlI2ny0ZTfHiuhTgfRjNp9sEwt654DHWcmEkeHZU7HH/
 5sYBWOffffkyw==
Date: Mon, 07 Dec 2026 03:18:59 +0000
To: qemu-devel@nongnu.org
From: ash <tnuha@proton.me>
Cc: Richard Henderson <richard.henderson@linaro.org>, ash <tnuha@proton.me>
Subject: [PATCH 0/2] tcg/optimize: Fold vector add and subtract instructions
Message-ID: <20261206-simd_arith_transfer_functions-v1-0-2d603dfa8678@proton.me>
Feedback-ID: 201379673:user:proton
X-Pm-Message-ID: 079bafec35f1aed6262936fc31ef759f802134a8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.16; envelope-from=tnuha@proton.me;
 helo=mail-4316.protonmail.ch
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes abstract state used by the optimizer
to support wider bit arrays (e.g. 128b and 256b wide).
Also introduces lanewise arithmetic for
add and sub instructions.

Signed-off-by: ash <tnuha@proton.me>
---
ash (2):
      tcg/optimize: Use 256b integers in `TempOptInfo`
      tcg/optimize: Add transfer functions for SIMD add and sub

 tcg/optimize.c | 144 +++++++++++++++++++++++++++++++++++++++++------------=
----
 1 file changed, 104 insertions(+), 40 deletions(-)
---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
change-id: 20261206-simd_arith_transfer_functions-4fc9c1228b57

Best regards,
-- =20
Ashton Hunt <tnuha@proton.me>



