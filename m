Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1904606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=aOyFiqMz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfe37-00017D-16; Mon, 21 Dec 2026 09:07:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2c-00015h-Gz
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:09 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2a-0001xc-Vg
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797862022; bh=t1SuWjvzVHmfsKL3xBPszNxpNZcqBV7rugwvp1KGREE=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=aOyFiqMz5zIHU4nrMh23uz1mBtnGc3n5kJCS1UReJ+YTTWJpDgwJZTyKf8+M0oHHa
 Pa35vORmnH8Y52wKF5Wci0crFDYM4AaKzZdRntlST4rqigRqe9uB+fTH5Y3l9Ar8wn
 NvJdYGGRIXI1je4bCDYC4ZtgRT05EFVZ5qXd4PsM=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 15:07:02 +0100 (CET)
X-EA-Auth: GBXE7vd1KbGGqRyUkn7cUpllBYGSjE8rSoYpxzgkCSxxWFPVHu5LM9veqw4SLbaS92p+cPNT3paoBawb/eKLx23MwRcVAr86
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Fam Zheng <fam@euphon.net>,
 Fabiano Rosas <farosas@suse.de>, Darren Kenny <darren.kenny@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Craig Lalley <mr_lalley@yahoo.com>,
 Jens von Bulow <jens@tnt.co.za>, Helge Deller <deller@gmx.de>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 4/7] hw/scsi/lsi53c895a: Return SFBR on reads of register
 0x08
Date: Mon, 21 Dec 2026 15:06:35 +0100
Message-ID: <20261221140639.16586-5-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221140639.16586-1-philmd@mailo.com>
References: <20261221140639.16586-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
 helo=mailo.com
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

From: Craig Lalley <mr_lalley@yahoo.com>

Register 0x08 is SCSI First Byte Received, not the PCI Revision
ID, but reads returned 0.

Fixes: 985a03b0ce38 ("Real SCSI device passthrough (v4), by Laurent Vivier.")
Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
[PMD: Split patch, reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@mailo.com>
---
 hw/scsi/lsi53c895a.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index dc72e7ab31df..218c2b6c80a3 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -1641,8 +1641,8 @@ static uint8_t lsi_reg_readb(LSIState *s, int offset)
     case 0x07: /* GPREG0 */
         ret = 0x7f;
         break;
-    case 0x08: /* Revision ID */
-        ret = 0x00;
+    case 0x08: /* SFBR */
+        ret = s->sfbr;
         break;
     case 0x09: /* SOCL */
         ret = s->socl;
-- 
2.55.0




