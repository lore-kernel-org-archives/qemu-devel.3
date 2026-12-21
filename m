Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDAB606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=JfTfjv/F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfe2l-00016g-Kq; Mon, 21 Dec 2026 09:07:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2Y-00015P-KN
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:08 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2S-0000ku-UH
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797862000; bh=teO1DlFFHSgnKKW4VmaR1gvB0wyj32Wu2sw+xHchwQ4=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
 MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=JfTfjv/F6XpGhnqjSQZ+c72suj2cy1n3xBRRV1XoThLwQ6EmXEYi3wxSk5n2PnS5l
 HvGi8hGXQrmdtqX0kCscS2xawdM+QLDIu3tpS9KPs44D3jUCq9rfzO3qnmMnzCYYiQ
 /1BKKu90KkbQEIDI0QRnzEiRmif4xSEjrS4T06HU=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 15:06:40 +0100 (CET)
X-EA-Auth: B+cC6HvLHeNHLlXNZrv0kZSByFPz3F0WoizIzSgqtf6iDyiRG36d6LCL1z2L+/dD/7H5TB7ugdsFWsfsO3UBFNcZ8Sj6br9Y
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Fam Zheng <fam@euphon.net>,
 Fabiano Rosas <farosas@suse.de>, Darren Kenny <darren.kenny@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 0/7] lsi53c895 driver fixes
Date: Mon, 21 Dec 2026 15:06:31 +0100
Message-ID: <20261221140639.16586-1-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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

v2: split in logical changes, simplify descriptions

v1: https://lore.kernel.org/qemu-devel/20261216214817.24679-1-deller@kernel.org/

Craig Lalley (7):
  hw/scsi/lsi53c895a: Factor out lsi_reset_operating_registers()
  hw/scsi/lsi53c895a: Do not reset SCSI bus on ISTAT0.SRST
  hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
  hw/scsi/lsi53c895a: Return SFBR on reads of register 0x08
  hw/scsi/lsi53c895a: Implement the general-purpose timer
  hw/scsi/lsi53c895a: Do not execute Select while STO is latched
  tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST

 hw/scsi/lsi53c895a.c               | 184 ++++++++++++++++++++++++++---
 tests/qtest/fuzz-lsi53c895a-test.c | 133 +++++++++++++++++++++
 hw/scsi/trace-events               |   4 +
 3 files changed, 307 insertions(+), 14 deletions(-)

-- 
2.55.0




