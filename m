Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72D4606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=kugIQCmz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UIWZWYob
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xasW1-0001WH-TR; Tue, 08 Dec 2026 05:33:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xasW0-0001Vv-1Y
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:33:44 -0500
Received: from delivery.antispam.mailspamprotection.com ([185.56.87.3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xasVx-0005Un-Re
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:33:43 -0500
ARC-Seal: i=1; cv=none; a=rsa-sha256;
 d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796726016; 
 b=AggBFNpgzzACNWbJnPsUZSPmW1c8WSq4jZkcSsq8LnoAP4aTYNPv9RFbdRIFRaKEoLHtKLcDvK
 85QfGNCPElJW3Dw1Td9dzJArmcnszdeHMi5wYwSYnPPdOS74SQcTBePNniXsNDsPTrPjVR9i45
 iJokVddposzKKg6/MsXNWp8vluqNijGHneVOUuSwGRknT4OAkNKyhCAA7hsuC/9uKftdKX8P7+
 MAPIqSeQU6KBaVdCjLfeGLhg0nILJ52txYKWKVUqPVuP0BrwsWYXf+eLRr5naK8pd9eRu5oFmU
 c2a8fT4olRrLoubXsczJpWWscKR/mpeWRu6Zag/x3uAINQ==;
ARC-Authentication-Results: i=1;
 outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
 smtp.remote-ip=35.214.173.214; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed;
 d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796726016; 
 bh=eqb7YdfpkylEl74zgIDPEarkT1b0YAKmbusTU24PGBk=;
 h=Cc:To:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:
 Subject:Date:From:DKIM-Signature:DKIM-Signature;
 b=NLA+IElN+Zcl21GswcLULmv1j+k2WtuWtLNXMzMvHqTvQvTJRVvFqp1NDBb2GdUdxyzsGs/jpi
 1ni6VLgTSd0/tQ+ZFnzvxW/6p5Pa/FpuS7kT/MyrmLrGpv2/KgN9ho/VpR1Ld5JOJLFfjHZLP8
 VU7j/SObeVerOoTOumyWgFSRyCn1PsA4XRMwPgq11FEY10W3YkCW2+E03k4HLFj8MZQhXdn4Nz
 zOI5E/X7eNQ3OqG4beMCt01lvL3fFK7fBgJ1R11yI3u6Hm16gaBidtEPW0xuGLnZu3XbFRsUX1
 J4+H6ln3Vef4XlRgMbIzRWn8fBsQdlB6uf2dohcVNJZlSg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
 :Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
 :Date:From:Reply-To:List-Unsubscribe;
 bh=Pd4dqumEZRYD/Cpjd56/Gp8AA0Yqa0wom5zJ7wAPiAU=; b=kugIQCmz/HUb5cm/MjV7mfQ+l0
 SiQBTfoLlHA0aS/8CQ/71hRTgRz850K+bryFJLQsQqW/pDQBLVMd77ObEfxhqa+rXA44KGXBdicjG
 bD14GCzhj4muu5KABFLfGtxZUQ61XKkXrky9TsqoiUfGNp+L+lc79xzTyxd6/PwjhAvM=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214]
 helo=esm19.siteground.biz)
 by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with
 esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384 (Exim 4.100.3)
 (envelope-from <francesco@valla.it>) id 1xasVq-0000000ERuA-07R4
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:33:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
 s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
 list-subscribe:list-post:list-owner:list-archive;
 bh=Pd4dqumEZRYD/Cpjd56/Gp8AA0Yqa0wom5zJ7wAPiAU=; b=UIWZWYobGkw5CamsV3vx9AYpYt
 KPCffCKsmt2gRi4XM4AvCvMinsCZsqS3oWOKCXhHd1BnlQn3Xn3hNZCmTCYl3EoBSKBVWNWKwvokz
 0oBV5n1E+vTa0Q/FJMWzxjI3N7iIU3aHUZcoi+CuHw/Wottf3UgwhDoYyeY3v4Lbp6Wc=;
Received: from [79.28.115.6] (port=60067 helo=[192.168.178.175])
 by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <francesco@valla.it>)
 id 1xasVl-00000000B8H-2UQA; Tue, 08 Dec 2026 10:33:29 +0000
From: Francesco Valla <francesco@valla.it>
Date: Tue, 08 Dec 2026 11:33:29 +0100
Subject: [PATCH v2] update-linux-headers: strip endianness-aware __counted_by
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-counted-by-xe-v2-1-2b39428258ac@valla.it>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNyw6DIBBFf8Ww7hgGn3TV/2hcII6VxkADaDTGf
 6+P5UnOPXdjgbyhwJ7JxjzNJhhnDxCPhOlB2Q+B6Q5mgosSBS9Au8lG6qBdYSHIsC6Ro5SyJnZ
 sfp56s1y9d3NzmNov6XhGTmMwITq/Xocznt7dRl5hVeR5lgrJUQBC75XVFLR7zWocVWoia/Z9/
 wNmoJ0gswAAAA==
X-Change-ID: 20261205-counted-by-xe-31861019998e
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Cornelia Huck <cohuck@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1317; i=francesco@valla.it;
 h=from:subject:message-id; bh=eqb7YdfpkylEl74zgIDPEarkT1b0YAKmbusTU24PGBk=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNnid376LrhU8pFvZpOCV2dAp5d8/5Z7f2JqrIK2WoomT
 HK5sUC8o5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE8gQBi5OAZjIzNuMDL/3TzoXvfJ2kfwT
 zeAQr82mIV6vOX6of2zZP0mK52uWzypGhpt3apbu7WZey1T1S6Bn+tnVmUuyTOZZtx/ZwNk+e9+
 6S6wA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - nongnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: dfe718e50ab84b3e45909623b182a702
X-AntiAbuse: ID - dfe718e50ab84b3e45909623b182a702
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xasVq-0000000ERuA-07R4-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
Received-SPF: pass client-ip=185.56.87.3; envelope-from=francesco@valla.it;
 helo=delivery.antispam.mailspamprotection.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Deal with the endianness-aware __counted_by_be() and __counted_by_le()
annotations in Linux headers just like with __counted_by(): stripping
them.

This is required to properly use the virtio_can.h header on non-Linux
platforms.

Acked-by: Cornelia Huck <cohuck@redhat.com>
Signed-off-by: Francesco Valla <francesco@valla.it>
---
Changes in v2:
- Rebased against master
- Gather Acked-by (Cornelia)
- Link to v1: https://lore.kernel.org/qemu-devel/20261107175443.29012-1-francesco@valla.it
---
 scripts/update-linux-headers.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/scripts/update-linux-headers.sh b/scripts/update-linux-headers.sh
index 3c3a0e9394d2..d3f843356507 100755
--- a/scripts/update-linux-headers.sh
+++ b/scripts/update-linux-headers.sh
@@ -92,6 +92,8 @@ cp_portable() {
         -e "$arch_cmd" \
         -e 's/__bitwise//' \
         -e 's/__counted_by(\w*)//' \
+        -e 's/__counted_by_be(\w*)//' \
+        -e 's/__counted_by_le(\w*)//' \
         -e 's/__attribute__((packed))/QEMU_PACKED/' \
         -e 's/__inline__/inline/' \
         -e 's/__BITS_PER_LONG/HOST_LONG_BITS/' \

---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
change-id: 20261205-counted-by-xe-31861019998e

Best regards,
--  
Francesco Valla <francesco@valla.it>


