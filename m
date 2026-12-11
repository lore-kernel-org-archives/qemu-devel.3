Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4A7606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm3 header.b=gLe/8L7T;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hP0bPntU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbymJ-0003Yq-DO; Fri, 11 Dec 2026 06:27:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymB-0003X3-C2
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:26:59 -0500
Received: from fout-b2-smtp.messagingengine.com ([202.12.124.145])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbym7-0005nD-5X
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:26:57 -0500
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfout.stl.internal (Postfix) with ESMTP id 79B3D1D00304
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 06:26:51 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Fri, 11 Dec 2026 06:26:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:message-id:mime-version
 :reply-to:subject:subject:to:to; s=fm3; t=1796988411; x=
 1797074811; bh=cvDiO//AxWgZzQJVQNS75RbGsUQPW8NYNbtp8LEhVYM=; b=g
 Le/8L7TPKsOOSmj6a6whFfik1AMc3SSjCOiFsS0N3qr94v7VIexShozbK4CzASOY
 AHMbUsJ00F1RLT6NhukNo5QG+TXzDWtyYKWM5D30LmiO65vAMvjgSDZrFO3kO80r
 YxH0bjARJXxFEsRVE63Pr2CH2pDo/9iECspjcxN+RJK5DXfO4CFjtS8dMc7HpdE1
 Ie962sp1yA1KgwVr+0rae1T6D2zLJZb3FXTwSWIeZQp5C3U6F6jGi6ooB6WiXHHd
 Cu0hAM8/RerpLXf26c1sFr3O1ULbCawbB7zrphVlQYPUw5HAV6r0f2U0FiKSGV3r
 Y17KRgY5YIghWFL+Cx5tA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1796988411; x=1797074811; bh=cvDiO//AxWgZzQJVQNS75RbGsUQP
 W8NYNbtp8LEhVYM=; b=hP0bPntU0dPAu8ljHDsW3kqemR6iOyjCbALOx1cvLbgU
 HqtWCQ3orv0R/nz4x48XgkODy2u/3xhHOjxatk/lzt6iWLW6YpH49/hT/d9Lms/r
 FWbX8lQCmInrv6nmMQIBU4rk4+Z2rE3HS4J7Mpzjb/QqIDlx7rUVYdKjAqcFNCKz
 Vt6XeYhdIj7xIbLgCDEmwHQEJAD1490uwMiHSPA5OldY2AbeHvJXhyXV9IF+rxZ6
 h9GMuEpZTAwfyiGqBjiKnDzJ6FVzdrd6d7acIMQZRA/UbvMm+QWtxQNuVmO90Po2
 7EGuSDSQPHAAgvwAaqsyiji68qVk+AvS3Kqam9eFQg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796988411; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm3:rsa-sha256:h8s1YJrhCqTKGNk2qpNrsiClnH3xyVzAPJQYs4cTESyHocc
 NZVYLm37b7uwlDb9+xHaiXmxG5ckPWyEic2tMb/JDHvkBCD0e9KVxIG7xhha6fX3
 ViySnfYsVysqJYO7OC6Z26jh/8dE+aDXUMgXTWXxtgv7kIfp0ACd2eTxFnYSzNNw
 f62jDPRZsadUSjYHLPkGQv04EiLBef/BkDitrZFu9M/8AmCDARomYdD6UFlMSk57
 Ny8DIpDlYeov3cpzHaTaV1dUBYtBrdoYk3w/Q+yCdWxFVPg9np/D513TK6ljR98S
 +RyTIjFNQVgjme+vIlePgkhxY3PkBe2M72OiTow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:4x+8M2b8go1CwIr0M276Rhx8e5w2gQ+ReURecCzHeq4=:WbsgtpXIw+4xSQNCbnUwDQue1sF1zz6v+VRfonLbD9I=;
X-ME-Sender: <xms:-t0baxfhdl8wSCzTf8cfXYI6senpJ8T7Gi8ueBAYRTSH9tMsnFgzSA>
 <xme:-t0ba6KfPHZHBVIF_whkvY5kyeMcenbaZ4-FSyCnyQoVfiZ5SP-GqOq--Ey-upPDM
 Q-xYTdjqM7RTZdV9nZ9V2n-n18PEL2QncIu6JJZdIcT1jZZxGk9JrFO>
X-ME-Received: <xmr:-t0ba5j6m4Itg8fx1PxmMlEitQCtlfNdkK4xAiqemhi45OK6BaLCg11xX9HR4Mp6rqIg0z5v66nbbvxd7kGSkFcrPrTa_tt6vJQpVwK6DIJfZBc7K0CQD9zBMg>
X-ME-Proxy-Cause: dmFkZTFvjsPaHKfDTUpksu+AsCtteU81RVKBPOvLwzbJgvNN20eERB8CmY46Vu0oPUVCfp
 kGdmbc/d7x+AD8M+jcqNt3awX16D/kPjE/mYPYDMQ9ZqkLJ1ajilZhSoWHjt3xkdzSK+aq
 FgQWRzgd/qAnVyIaxtFCOW6KXNhFHfEGuCnVaWt+zVvpzm8XLBEquMG2PN2o8/nmn6BDug
 WiiZewyB10Xh4W6s5edk91fFrHtIaNNe17pn/lSsUPigx6HLk1f5G5UthtaeNYQh8I5+lO
 M1TNOifIhx28txghePX8G+RVGsP2RBQS43nRIQBWNpLWdww96+T2oRmJnV/O4KvXRbbgZ9
 AFrrEJZyZ+MccciAl93rZJzRTBPfrRRnb23d02rKBvCMxL90Dt80PDIvDkz/MbB5bqiTBS
 9T/yMNkwHGybCjtfNbqif5JkBUOIXuL7Uwr1BxcoyFB1RIHu8HDUIPrVprAKJ1Vp+hKwdR
 fkZGpB7v81It3qnuv/1d45TMT2Zvm0++aAsQnXJMFoyyx6QHIWyOEBWszTW11hMtLIrhab
 wy0DkxGs/6Q/hoZ2ShMFx67yyNR2QLItzIHVFCCmMVhXjxHhXLMojIYwadFeeLLIYHHpAU
 8EaxXFEuiWTbOVmNIE4j633VQnV4bsUulsmSZGlJ8PjOlyqttHKU8UW3ZNGQ
X-ME-Proxy: <xmx:-t0bawRHfJLCJfV99NEDY7Waf5e8CnEXZhtPVXG67__AkzxvGNRlqw>
 <xmx:-t0ba7Wwq-F4CWlGVv69w1LNUWks1hfSbR6LmRstih_Fl79eh9OOEQ>
 <xmx:-t0ba0RJaMLbzzfFdIFsyxH2kdMZKr9PFSyyBxsY6wrxMSVvL4Zwtw>
 <xmx:-t0ba1ken0I3BGKIfKmyfpedFB5hOkUdvQxgdErlKTQ7o70KvRLtMg>
 <xmx:-90bawrxi17VI45Js09QRlI8EGMbFLgVwMOGN9-L44J4yRdE4z7fTjL7>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 06:26:49 -0500 (EST)
From: Klaus Jensen <its@irrelevant.dk>
Subject: [PATCH 0/5] hw/nvme: format nvm race fixes
Date: Fri, 11 Dec 2026 12:26:41 +0100
Message-Id: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPHdG2sC/yXMUQrCMBCE4auUfXbBhBBaryI+xO2kbqGtbKoIp
 Xdv1McPZv6NCkxR6NJsZHhr0WWucKeG5JHmAax9Nfmzj875yFk/nBeb0sqWBIyQpe1C6KKA6ut
 pqJNf8Xr7u7zuI2T9ZmjfD6IUKeVzAAAA
X-Change-ID: 20261126-fix-format-race-e4fc894496ce
To: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>, 
 Klaus Jensen <its@irrelevant.dk>, Jesper Devantier <foss@defmacro.it>, 
 qemu-block@nongnu.org
Cc: Klaus Jensen <k.jensen@samsung.com>, qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1650; i=k.jensen@samsung.com; 
 h=from:subject:message-id;
 bh=WbsgtpXIw+4xSQNCbnUwDQue1sF1zz6v+VRfonLbD9I=; 
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0o0bkFGdEFaTCtrQTBEQUFvQlRlR3ZNV
 zFQRGVrQnl5WmlBR3NiM2ZlMU5jMDRzdWQyS2FHUTRNcXFNQXFGCkFqRFN0TUF1TFdZVnZIQi81
 SFU1ODRrQk13UUFBUW9BSFJZaEJGSW9NNnAxNHR6bW9rZG13RTNocnpGdFR3M3AKQlFKckc5MzN
 BQW9KRUUzaHJ6RnRUdzNwVUtvSUFMZk0xN3ZMRU5wbDMrMDFyaXFDcFdJMXpmamc1U0ZLSnl3Wg
 pIQzExR1B1OFhJc0IraUYyR2t4VklJM2JwQVpMS1dTcmdFOHczcVFxenlRUjREZE5ZejhGOUZNY
 01QdndkQzBiCnZIcGdGY0FFK1RYZWRNYWZ0USsxS25ZOWExWFBNT2hKY21YbmgzN1lQQXFnWExM
 akZwcjBUU3Fsa1RCUVM2NFYKV0NIaUhPQy9Xczc5MVlLd0JQeEVXZGJ1K2pWYk5OcS9QWmQ1OFh
 yMWdrMHk5SjA0VHpFc1Z4V2lYYW1UZXN6YQpER2U3RGhab1pkTnJHdkhmR0lKTzJ3OE1BKzg4QT
 FvRlhHNnorVUhRM1hzdHIrVHRnaHlPbXE5d0UzTnd6WC9NCmo4ZDduWC9aNkE2eEpDWWpPNmZkZ
 VJYVVU0MEd5Yk45T3UvTDErRnl1cElvYWF0eGs3eG9JS2VBCj1lMmUxCi0tLS0tRU5EIFBHUCBN
 RVNTQUdFLS0tLS0K
X-Developer-Key: i=k.jensen@samsung.com; a=openpgp;
 fpr=DDCA4D9C9EF931CC3468427263D56FC5E55DA838
Received-SPF: pass client-ip=202.12.124.145; envelope-from=its@irrelevant.dk;
 helo=fout-b2-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Several bugs are filed that all circel around an inherent race between
the format command and "multi request" commands (Copy and other commands
that bounce data).

The bug reports comes up with various variations of snapshotting the
namespace geometry to deter potential heap OOBs, but that is a temporary
bandaid because we need to modify all potential multi-req callbacks, and
the risk that we introduce the same bug again is high.

Instead, the suggested fix here is to start tracking if or not a
namespace is "busy" (i.e., by counting outstanding I/O commands). Format
can then check if the namespace is busy, and if so, reject the command
with a Command Sequence Error.

Additionally, a range of bugs (concurrent namespace attachment and
missing cleanup) related to broadcast format are fixed by properly
keeping track of what namespaces are affected ahead of dispatching the
format.

Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
---
Klaus Jensen (5):
      hw/nvme: fix stale source namespace in copy
      hw/nvme: reject Namespace Attachment of a formatting namespace
      hw/nvme: fix namespaces stuck in format-in-progress
      hw/nvme: reject formatting if commands are outstanding
      hw/nvme: reject a copy reading from a formatting source

 hw/nvme/ctrl.c | 104 ++++++++++++++++++++++++++++++++++++++++++++++-----------
 hw/nvme/ns.c   |   2 +-
 hw/nvme/nvme.h |   7 ++++
 3 files changed, 92 insertions(+), 21 deletions(-)
---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20261126-fix-format-race-e4fc894496ce

Best regards,
--  
Klaus Jensen <k.jensen@samsung.com>


