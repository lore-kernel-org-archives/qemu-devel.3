Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CAE606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=csPTfvst;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Iou/wG1P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDW-00021A-8m; Mon, 07 Dec 2026 14:17:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeDI-0001dr-HI
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeDF-0007aU-UF
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671045;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1yvmslSM+CJIELTxAbErjt7i2ITNtgtcCQ+a7m8BFuU=;
 b=csPTfvstwFma7yAbhHJN1q6y8d8j0SR/Ab/wdBB5EVfOs35vrN/hotUxMm3U3dh++SVKOZ
 jUtF9bnYWKsU/14GZHOWUhkIDzvSagcXLtHUWsWdvzQKJ/fqV6/LFBxr87A6kirECJ0bUU
 nc73jFhaqvXXQlKvP3ZhT4DSn21OMWg=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-524-aG9Qo49SNx63BCViflkATQ-1; Mon, 7 Dec 2026 19:17:23 +0000
X-MC-Unique: aG9Qo49SNx63BCViflkATQ-1
X-Mimecast-MFC-AGG-ID: aG9Qo49SNx63BCViflkATQ_1796671042
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921d9a3a6edso76186906d6.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671042; x=1797275842; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1yvmslSM+CJIELTxAbErjt7i2ITNtgtcCQ+a7m8BFuU=;
 b=Iou/wG1Pexild5zJv9HfCMZgAJWrZQLEa499VVfN2ZIlY9uyPGjj8hr276PNsTEULx
 FWN1ev3w1I7tSCCMsz7K6iTNXrUihycYiWYTynKW1/BMFKG1utUJbXCdlPPCYkxP6hf8
 Clzff5D+XwH348Zzh05xD3lxfODNO/4thtc7CPypBZjKZxEb2/nmM/ymqGWfAScUoltU
 6gUzfpaNH+VAhAM0rxsLfHAydkT5o53jyb/clvRzlxW+PJfB7ijkwkPK29IvXM8pt3Dd
 WjBUptkduYTQzohF3tD5BwScPIifKSeqJIPPU5WnnEd1BizlzQH02FedfBvnpuLzdnVV
 TYWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671042; x=1797275842;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1yvmslSM+CJIELTxAbErjt7i2ITNtgtcCQ+a7m8BFuU=;
 b=qD02VoaXIymCGq8WOFTV/CZjlkXur1S/BbiYPENdB5jxKeiBWgTNWdplp8mGzIfcXQ
 ZAj4nr1AJwLdFYmM5i+Z+b9iJTa/2/V/rV2YLi3siY7tgy//iFHkpd7PqSpN1TI3TeOP
 tjriiQb0g1PTDanHC8BvGj4FF9TBKivZ7Tlm4zX6QE7HewyLtwZ1egt0r7cTIIAYBnbh
 /rDrajJmKFLS/sZE2cBIgd5XF3qvIYBqZrS7EDXTkQQpehwpwK2JE43hbfC3rXKZUKwX
 vyFo3TUsJbsh+VYgGvbun8NPm/nM0nRdQYDUswg20IvrYMzHg8Yg5dM6lyV7/dXsg3C1
 AAnQ==
X-Gm-Message-State: APuU4Z8ufbJMD+e2vpzJYBCJyVGDWfopPEjmpauIQnabAJUKHqTN5gA6
 oal9HwtDsoNpUr+GiMhkbZsQsCEeqiEzPD1Ak+RVIBJD0OMsztYa1borHhEvYKfzVjhB0ByYmYQ
 iijgnJnIa/buiUr6d45xLiqleL8O3YLoMxRTyPDcDQZslY+7EysTF0WR2sdaiSamOjurzTtUMvS
 hjZbiZ7HqfOornS/F2llolL+DaU7uMxQTLg0+HDw==
X-Gm-Gg: AZFdTZfXGkZZeQ8yer4Pkpg6gW+0gP/GiDLM9geo5lLDsHlf2VQstkIYozcElBxF+SH
 eAiSbX8lEQdpEhZtUe4+lkEUyjWbxdiCDX+CNn8NXdmpDk1VgzVLZxMqPsUpQEGzZbV+HhoukeZ
 hXtOwYGg6fg4KuYKC5nbQrUQxCWE7NHYnl/GAMWbD9sLb36INNGqDHYAOejb4QPsLB8P3lmJNoQ
 XCXF6kDey/MnRwOFRKOmvVCPn0fhI8sgFZ2V6EbmR08uuX34yUgiJ+tzwLt44veqDRtxbO6vnB9
 j3d5ugxBKP+c+ooajMeIebcDebFtNUYdP+IPWJa41zyYiQeFeFsvPpUgrTtiv/NXjJ7p1A9S/JK
 0QvVNkc6IZ/DRL5FP6YFTIaH4UJVnzyu/tNWTiE2Fm1HN
X-Received: by 2002:a05:620a:3711:b0:93c:c1e8:6504 with SMTP id
 af79cd13be357-94a8278ed84mr1738667685a.23.1796671042326; 
 Mon, 07 Dec 2026 11:17:22 -0800 (PST)
X-Received: by 2002:a05:620a:3711:b0:93c:c1e8:6504 with SMTP id
 af79cd13be357-94a8278ed84mr1738658785a.23.1796671041650; 
 Mon, 07 Dec 2026 11:17:21 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f389ccasm999848685a.2.2026.12.07.11.17.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:21 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 20/21] tests/migration-test: Rename the double-failure
 postcopy test
Date: Mon,  7 Dec 2026 14:16:43 -0500
Message-ID: <20261207191644.1521268-21-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rename it from "handshake" to "during-process" to leave the keyword
"handshake" for the new feature to be introduced.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 tests/qtest/migration/postcopy-tests.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/qtest/migration/postcopy-tests.c b/tests/qtest/migration/postcopy-tests.c
index 6c4fd31152..b770ad9ff4 100644
--- a/tests/qtest/migration/postcopy-tests.c
+++ b/tests/qtest/migration/postcopy-tests.c
@@ -111,7 +111,7 @@ void migration_test_add_postcopy(MigrationTestEnv *env)
                            test_postcopy_preempt_recovery);
 
         migration_test_add(
-            "/migration/postcopy/recovery/double-failures/handshake",
+            "/migration/postcopy/recovery/double-failures/during-process",
             test_postcopy_recovery_fail_handshake);
 
         migration_test_add(
-- 
2.56.0


